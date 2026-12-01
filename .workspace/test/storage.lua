-- Run from kora_drugs: lua .workspace/test/storage.lua
local ensured, ready, failure = {}, true, nil
local database = {}
local seedRuns = 0
Kora = { sql = {
    NULL = '\0kora_sql:null\0',
    ready = function()
        assert(type(RegisterLabTeleport) == 'function', 'helpers must exist before SQL can yield')
        return ready, 'database unavailable'
    end,
    ensureTables = function(specs)
        ensured[#ensured + 1] = specs
        if failure then return nil, failure end
        local reports = {}
        for _, spec in ipairs(specs) do
            local created = database[spec.name] == nil
            local rows = database[spec.name] or {}
            database[spec.name] = rows
            if spec.seed and (created or not spec.seed.once) then
                seedRuns = seedRuns + 1
                for _, row in ipairs(spec.seed.rows) do rows[row.step] = rows[row.step] or row end
            end
            reports[#reports + 1] = { table = spec.name, warnings = { 'collation differs' } }
        end
        return reports
    end,
    query = function() error('storage must be created through ensureTables') end,
}, logging = { warn = function() end } }
GetCurrentResourceName = function() return 'kora_drugs' end
AddEventHandler = function() end

dofile('server/schema.lua')
local tables = {}
for _, spec in ipairs(KoraDrugsSchema) do tables[spec.name] = spec end
assert(tables.kora_drugs, 'schema declares the steps table')
assert(tables.kora_drugs.indexes[1].unique and tables.kora_drugs.indexes[1].columns[1] == 'step', 'steps stay unique')
local seed = tables.kora_drugs.seed
assert(seed.once == true, 'the SQL schema must seed only when the table is created')
assert(#seed.rows == 29 and seed.rows[1].step == 'Weed:pick', 'the schema retains its bundled rows')
dofile('server/schema.lua')
assert(KoraDrugsSchema[1] == tables.kora_drugs, 'glob reload keeps the first declaration')

Config = { storage = { exampleData = false } }
dofile('server/_functions.lua')
assert(#ensured == 1 and ensured[1] == KoraDrugsSchema)
assert(tables.kora_drugs.seed == nil and seedRuns == 0, 'an explicit opt-out starts with an empty table')
dofile('server/_functions.lua')
assert(#ensured == 1, 'glob reload must not initialize twice')

kora_drugsServerFunctionsLoaded = nil
ready = false
local ok, err = pcall(dofile, 'server/_functions.lua')
assert(not ok and err:find('database unavailable', 1, true))
assert(#ensured == 1, 'must not ensure before database readiness')

kora_drugsServerFunctionsLoaded = nil
ready, failure = true, 'CREATE permission denied'
ok, err = pcall(dofile, 'server/_functions.lua')
assert(not ok and err:find('CREATE permission denied', 1, true))

local function start()
    kora_drugsServerFunctionsLoaded, KoraDrugsSchema = nil, nil
    dofile('server/schema.lua')
    dofile('server/_functions.lua')
end

ready, failure = true, nil
Config = { storage = { exampleData = true } }
start()
assert(seedRuns == 0 and next(database.kora_drugs) == nil, 'enabling examples does not seed an existing empty table')

database = {}
start()
assert(seedRuns == 1 and database.kora_drugs['Weed:pick'], 'a new table receives the bundled rows by default')

database.kora_drugs['Weed:pick'] = nil
start()
assert(seedRuns == 1 and database.kora_drugs['Weed:pick'] == nil, 'a deleted example stays deleted after restart')

database.kora_drugs = {}
start()
assert(seedRuns == 1 and next(database.kora_drugs) == nil, 'deleting all rows leaves an existing table empty')

local waited
Kora.sql.awaitTables = function(names) waited = names; return true end
assert(KoraDrugsAwaitStorage() == true and #waited == #KoraDrugsSchema and waited[1] == 'kora_drugs',
    'scripts that read at load wait for the declared tables')
print('kora_drugs storage: first creation, opt-out, persistent deletions, readiness and failure checks passed')
