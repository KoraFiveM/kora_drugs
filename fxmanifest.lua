fx_version 'cerulean'
name 'kora_drugs'
game 'gta5'
lua54 'yes'
author 'Kakarot'
description 'Allows players to deliver packages and sell drugs to npcs'
version '1.0.0'
dependency 'kora_lib'
dependency 'kora_core'
dependency 'kora_sql'
dependency 'kora_inventory'
dependency 'kora_target'
-- dependency 'kora_weathersync'
provide 'qb-drugs'
shared_scripts {
    '@kora_lib/init.lua',
    '@kora_core/init.lua',
    'shared/config.lua',
    'shared/constants.lua',
    'shared/recipes.lua',
    'shared/steps.lua'
}

-- Scripts are listed explicitly, not by 'client/**.lua' / 'server/**.lua', so each file loads
-- exactly once and the FFT hooks load last. Add new files here.
client_scripts {
    'client/_functions.lua',
    'client/Cocaine.lua',
    'client/Cornerselling.lua',
    'client/Meth.lua',
    'client/Weed.lua',
    'client/creator.lua',
    'client/plantSpawns.lua',
    -- Optional FFT hooks: returns immediately unless fft_kora_hooks is true.
    'client/fft_hooks.lua'
}

server_scripts {
    '@kora_sql/init.lua',
    'server/schema.lua',
    'server/_functions.lua',
    'server/Cocaine.lua',
    'server/Cornerselling.lua',
    'server/Meth.lua',
    'server/Weed.lua',
    'server/craft.lua',
    'server/creator.lua',
    'server/creator_suggestion.lua',
    'server/events.lua',
    'server/plantSpawns.lua',
    -- Optional FFT hooks: returns immediately unless fft_kora_hooks is true.
    'server/fft_hooks_server.lua'
}

server_script 'server/kora_versioncheck.lua'

-- Client-side Kora.lang reads these with LoadResourceFile, which only sees
-- files shipped to the client.
files { 'locales/*.lua' }

-- kora_qa: Gherkin test scenarios (converted legacy tests), see [kora]/kora_qa/README.md
qa_feature '.workspace/qa/*.feature'

