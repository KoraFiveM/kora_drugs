if KoraDrugsSchema then
    return
end

KoraDrugsSchema = {
    {
        name = 'kora_drugs',
        charset = 'utf8mb3',
        collate = 'utf8mb3_general_ci',
        columns = {
            { name = 'id', type = 'int', auto_increment = true },
            { name = 'step', type = 'text' },
            { name = 'locations', type = 'longtext' },
            { name = 'data', type = 'longtext' },
        },
        primary = { 'id' },
        indexes = { { name = 'step', columns = { 'step' }, unique = true } },
        -- Install bundled steps only when this table is first created.
        seed = {
            once = true,
            rows = {
                {
                    id = 1,
                    step = 'Weed:pick',
                    locations = '[{"coords":{"z":18.0300006866455,"y":5216.60009765625,"x":-2176.2900390625}},{"coords":{"z":18.32999992370605,"y":5221.56005859375,"x":-2177.39990234375}},{"coords":{"z":19.64999961853027,"y":5220.7900390625,"x":-2181.860107421875}},{"coords":{"z":19.8799991607666,"y":5224.83984375,"x":-2187.780029296875}},{"coords":{"z":19.80999946594238,"y":5230.31005859375,"x":-2190.080078125}},{"coords":{"z":19.0300006866455,"y":5213.2900390625,"x":-2185.219970703125}},{"coords":{"z":17.4,"y":5222.12,"x":-2170.71}},{"coords":{"z":18.04,"y":5223.3,"x":-2173.82}},{"coords":{"z":20.21,"y":5226.25,"x":-2181.23}},{"coords":{"z":20.46,"y":5223.69,"x":-2181.2}},{"coords":{"z":19.27,"y":5227.45,"x":-2179.72}},{"coords":{"z":18.26,"y":5226.21,"x":-2175.78}},{"coords":{"z":20.05,"y":5221.76,"x":-2179.8}},{"coords":{"z":19.56,"y":5210.68,"x":-2182.76}},{"coords":{"z":18.65,"y":5213.58,"x":-2175.17}},{"coords":{"z":19.19,"y":5210.63,"x":-2179.51}}]',
                    data = '{"maxGive":2,"pickingData":{"disable":{"combat":true,"vehicle":true,"move":true},"time":5000,"anim":{"flag":49,"clip":"a_uncuff","dict":"mp_arresting"}},"item":"wet_cola","respawnTime":1,"model":"bkr_prop_weed_lrg_01b"}',
                },
                {
                    id = 2,
                    step = 'Cocaine:pick',
                    locations = '[{"coords":{"z":45.78,"x":1459.67,"y":-2636.05}},{"coords":{"z":45.24,"x":1457.73,"y":-2639.24}},{"coords":{"z":44.59,"x":1461.45,"y":-2641.23}},{"coords":{"z":40.75,"x":1453.89,"y":-2658.48}},{"coords":{"z":45.5,"x":1466.87,"y":-2635.45}},{"coords":{"z":43.35,"x":1471.65,"y":-2642.82}},{"coords":{"z":40.01,"x":1457.46,"y":-2664.87}},{"coords":{"z":39.86,"x":1469.47,"y":-2660.95}},{"coords":{"z":44.8,"x":1455.99,"y":-2642.05}},{"coords":{"z":41.9,"x":1464.15,"y":-2651.75}},{"coords":{"z":40.48,"x":1462.24,"y":-2658.66}},{"coords":{"z":39.96,"x":1465.66,"y":-2662.34}},{"coords":{"z":40.68,"x":1458.6,"y":-2657.84}},{"coords":{"z":42.98,"x":1464.21,"y":-2646.77}},{"coords":{"z":43.73,"x":1464.5,"y":-2643.81}},{"coords":{"z":41.48,"x":1463.09,"y":-2653.79}},{"coords":{"z":42.08,"x":1455.39,"y":-2652.5}},{"coords":{"z":43.39,"x":1457.75,"y":-2647.15}},{"coords":{"z":43.01,"x":1455.75,"y":-2649.06}}]',
                    data = '{"model":"prop_plant_01a","icon":"BriefCase","respawnTime":1,"targetLabel":"Pick Cocaine Leaves","pickingData":{"time":5000,"disable":{"car":true,"move":true,"combat":true,"vehicle":true},"anim":{"flag":49,"clip":"a_uncuff","dict":"mp_arresting"}},"item":"coca_leaf","maxGive":2,"progressLabel":"Picking Coca Leafs"}',
                },
                {
                    id = 3,
                    step = 'Heroin:pick',
                    locations = '[{"coords":{"x":-2251.300048828125,"y":-99.18000030517578,"z":100.11000061035156}},{"coords":{"x":-2249.6298828125,"y":-92.97000122070313,"z":101.8000030517578}},{"coords":{"x":-2245.570068359375,"y":-85.12000274658203,"z":104.5}},{"coords":{"x":-2240.81005859375,"y":-88.4800033569336,"z":105.87999725341796}},{"coords":{"x":-2240.8701171875,"y":-93.36000061035156,"z":103.87999725341796}},{"coords":{"x":-2236.0,"y":-95.33999633789064,"z":102.5500030517578}},{"coords":{"x":-2240.60009765625,"y":-100.01000213623049,"z":100.48999786376952}},{"coords":{"x":-2246.2900390625,"y":-104.91999816894533,"z":99.2699966430664}},{"coords":{"x":-2243.639892578125,"y":-107.98999786376952,"z":96.70999908447266}},{"coords":{"x":-2254.219970703125,"y":-108.76000213623049,"z":97.25}},{"coords":{"x":-2247.330078125,"y":-108.91999816894533,"z":97.6999969482422}},{"coords":{"x":-2250.9599609375,"y":-111.22000122070313,"z":97.5}},{"coords":{"x":-2164.85,"y":5178.66,"z":14.04}},{"coords":{"x":-2163.23,"y":5181.33,"z":14.02}}]',
                    data = '{"targetLabel":"Pick Poppies","item":"poppy_resin","progressLabel":"Picking Heroin Poppies","maxGive":2,"respawnTime":1,"pickingData":{"disable":{"vehicle":true,"move":true,"combat":true},"time":5000,"anim":{"flag":49,"clip":"a_uncuff","dict":"mp_arresting"}},"icon":"Poppies","model":"prop_plant_01b"}',
                },
                {
                    id = 4,
                    step = 'Cocaine:lab',
                    locations = '[{"enter":{"x":951.0,"y":-1711.78,"z":30.78},"exit":{"x":1088.81,"y":-3187.57,"z":-38.99}}]',
                    data = '{"exitTarget":"Exit Lab","enterTarget":"Enter Lab"}',
                },
                {
                    id = 10,
                    step = 'Cocaine:powder',
                    locations = '[{"coords":{"z":-39.19,"y":-3195.11,"x":1086.55}}]',
                    data = '{"progress":{"label":"Making Raw Cocaine","disable":{"combat":true,"move":true,"vehicle":true},"time":5000},"targetIcon":"BriefCase","recipe":"Cocaine:powder","targetLabel":"Dry Coca Leaf","anim":{"dict":"mp_arresting","flag":49,"clip":"a_uncuff"}}',
                },
                {
                    id = 11,
                    step = 'Cocaine:cutting',
                    locations = '{"rotation":{"z":0.0,"y":0.0,"x":0.0},"coords":{"z":-39.13,"y":-3195.62,"x":1095.61},"offset":{"z":-0.502701,"y":0.445068,"x":-1.782227}}',
                    data = '{"recipe":"Cocaine:cutting","targetLabel":"Cut Cocaine","targetIcon":"BriefCase"}',
                },
                {
                    id = 12,
                    step = 'Cocaine:bagging',
                    locations = '{"rotation":{"z":180.0,"y":0.0,"x":0.0},"coords":{"z":-39.19,"y":-3195.78,"x":1093.16},"offset":{"z":-0.814194,"y":2.542969,"x":4.515137}}',
                    data = '{"recipe":"Cocaine:bagging","targetLabel":"Bag Cocaine","targetIcon":"BriefCase"}',
                },
                {
                    id = 13,
                    step = 'Crack:cook',
                    locations = '[{"object":"v_ret_ml_tablea","coords":{"w":242.55,"x":30.17,"y":3664.67,"z":40.0}}]',
                    data = '{"progress":{"label":"Cooking Crack","time":5000,"disable":{"combat":true,"vehicle":true,"move":true}},"targetLabel":"Cook Crack","recipe":"CrackRec:cooking","anim":{"dict":"mp_arresting","flag":49,"clip":"a_uncuff"},"targetIcon":"BriefCase"}',
                },
                {
                    id = 14,
                    step = 'Crack:bagging',
                    locations = '[{"object":"v_ret_ml_tablec","coords":{"x":26.02,"w":332.27,"z":39.92,"y":3660.51}}]',
                    data = '{"recipe":"CrackRec:bagging","targetIcon":"BriefCase","targetLabel":"Bag Crack","progress":{"time":5000,"disable":{"move":true,"combat":true,"vehicle":true},"label":"Bagging Crack"},"anim":{"clip":"a_uncuff","flag":49,"dict":"mp_arresting"}}',
                },
                {
                    id = 15,
                    step = 'Heroin:drying',
                    locations = '[{"coords":{"x":1389.64,"y":3609.13,"z":38.78}}]',
                    data = '{"progress":{"label":"Drying Poppies","time":5000,"disable":{"combat":true,"vehicle":true,"move":true}},"targetLabel":"Dry Poppies","recipe":"Heroin:dry","anim":{"dict":"mp_arresting","flag":49,"clip":"a_uncuff"},"targetIcon":"poppy"}',
                },
                {
                    id = 16,
                    step = 'Heroin:vials',
                    locations = '[{"coords":{"x":1390.35,"y":3603.56,"z":38.78}}]',
                    data = '{"targetLabel":"Fill Heroin Vials","targetIcon":"poppy","anim":{"dict":"mp_arresting","clip":"a_uncuff","flag":49},"progress":{"label":"Filling Heroin Vials","disable":{"combat":true,"vehicle":true,"move":true},"time":5000}}',
                },
                {
                    id = 17,
                    step = 'Heroin:syringe',
                    locations = '[{"coords":{"z":38.78,"y":3605.74,"x":1391.37}}]',
                    data = '{"recipe":"Heroin:syringe","progress":{"time":5000,"disable":{"combat":true,"move":true,"vehicle":true},"label":"Filling Heroin Syringe"},"targetLabel":"Fill Syringe","targetIcon":"poppy","anim":{"flag":49,"dict":"mp_arresting","clip":"a_uncuff"}}',
                },
                {
                    id = 18,
                    step = 'Meth:tele',
                    locations = '[{"enter":{"y":-2150.24,"z":38.55,"x":1002.1},"exit":{"y":-3200.83,"z":-36.39,"x":996.91}}]',
                    data = '{"exitTarget":"Exit Lab","enterTarget":"Enter Lab"}',
                },
                {
                    id = 19,
                    step = 'Meth:bag',
                    locations = '{"size":{"y":1.0,"z":2.0,"x":1.0},"offset":{"y":-1.7,"z":-1.01,"x":-4.9},"rotation":{"y":0.0,"z":0.0,"x":0.0},"coords":{"y":-3194.93,"z":-38.99,"x":1014.25}}',
                    data = '{"recipe":"Meth:bagging","targetIcon":"fa-solid fa-bag-shopping","targetLabel":"Bag Meth"}',
                },
                {
                    id = 20,
                    step = 'Meth:heat',
                    locations = '{"coords":{"x":1007.89,"y":-3201.17,"z":-38.99},"explosion":true}',
                    data = '{"targetIcon":"fa-solid fa-fire","targetLabel":"Heat Chemicals"}',
                },
                {
                    id = 21,
                    step = 'Meth:pour',
                    locations = '{"rotation":{"z":0.0,"y":0.0,"x":0.0},"coords":{"z":-38.52,"y":-3200.59,"x":1006.09},"offset":{"z":-0.41,"y":2.13,"x":4.79}}',
                    data = '{"targetLabel":"Pour Chemicals","trayLabel":"Grab Tray","targetIcon":"fa-solid fa-flask","recipe":"Meth:pour","trayIcon":"fa-solid fa-hand-paper"}',
                },
                {
                    id = 22,
                    step = 'Meth:smash',
                    locations = '{"coords":{"x":1012.04,"y":-3194.96,"z":-38.99},"bucket":{"x":1012.86,"y":-3194.13,"z":-39.2,"w":90.0},"size":{"x":1.0,"y":1.0,"z":2.0},"offset":{"x":-3.143311,"y":-1.666748,"z":-1.010128},"rotation":{"x":0.0,"y":0.0,"z":0.0}}',
                    data = '{"targetIcon":"fa-solid fa-hammer","targetLabel":"Smash Meth"}',
                },
                {
                    id = 23,
                    step = 'Weed:lab',
                    locations = '[{"enter":{"y":1882.02,"z":197.31,"x":-112.02},"exit":{"y":-3183.36,"z":-39.16,"x":1066.4}}]',
                    data = '{"exitTarget":"Exit Lab","enterTarget":"Enter Lab"}',
                },
                {
                    id = 24,
                    step = 'Weed:breakNugs',
                    locations = '[{"coords":{"y":-3205.360107421875,"x":1037.52001953125,"z":-38.16999816894531}}]',
                    data = '{"targetIcon":"weed","progress":{"disable":{"combat":true,"vehicle":true,"move":true},"label":"Breaking Down Weed","time":5000},"targetLabel":"Break Down Weed","anim":{"dict":"mp_arresting","flag":49,"clip":"a_uncuff"}}',
                },
                {
                    id = 25,
                    step = 'Weed:bagWeed',
                    locations = '[{"coords":{"x":1033.9300537109376,"y":-3203.719970703125,"z":-38.18000030517578}}]',
                    data = '{"targetIcon":"weed","progress":{"disable":{"combat":true,"vehicle":true,"move":true},"label":"Bagging Weed","time":5000},"targetLabel":"Bag Weed","anim":{"dict":"mp_arresting","flag":49,"clip":"a_uncuff"}}',
                },
                {
                    id = 26,
                    step = 'Weed:drying',
                    locations = '[{"coords":{"y":-3203.81005859375,"x":1035.8499755859376,"z":-38.16999816894531}}]',
                    data = '{"targetIcon":"weed","progress":{"disable":{"combat":true,"vehicle":true,"move":true},"label":"Drying Weed","time":5000},"targetLabel":"Dry Weed","anim":{"dict":"mp_arresting","flag":49,"clip":"a_uncuff"}}',
                },
                {
                    id = 27,
                    step = 'CornerSelling:settings',
                    locations = '[]',
                    data = '{"ripOff":0.2,"maxSell":15,"minPolice":2,"pricing":{"white_widow_joint":20,"ak47_1g":15,"purple_haze_joint":20,"blue_dream_1g":15,"crack_bag":15,"skunk_joint":20,"blue_dream_joint":20,"purple_haze_1g":15,"amnesia_joint":20,"amnesia_1g":15,"heroin_vial":20,"cocaine_baggy":20,"og_kush_joint":20,"og_kush_1g":15,"ak47_joint":20,"skunk_1g":15},"weedPercentAdjustable":true,"weedPercentFlow":0.2}',
                },
                {
                    id = 28,
                    step = 'Recipes:settings',
                    locations = '[]',
                    data = '{"recipes":{"Weed:drying":{"give":[{"item":"wet_cola","amount":1}],"custom":true,"receive":{"amount":1,"item":"dried_cola"}},"CrackRec:bagging":{"give":[{"item":"crack_rock","amount":1},{"item":"gram_bag","amount":1}],"custom":true,"receive":{"amount":1,"item":"crack_bag"}},"Cocaine:bagging":{"give":[{"item":"cut_coke","amount":1},{"item":"gram_bag","amount":1}],"custom":true,"receive":{"amount":1,"item":"cocaine_baggy"}},"MethSteal:acetone":{"give":[],"custom":true,"receive":{"amount":1,"item":"acetone"}},"Meth:pour":{"custom":true,"give":[{"item":"ephedrine","amount":1},{"item":"acetone","amount":1},{"item":"gram_bag","amount":5}]},"MethSteal:ephedrine":{"give":[],"custom":true,"receive":{"amount":1,"item":"ephedrine"}},"Mescaline:dry":{"give":[{"item":"cactus_bulb","amount":1}],"custom":true,"receive":{"amount":1,"item":"dried_mescaline"}},"Heroin:dry":{"give":[{"item":"poppy_resin","amount":1}],"custom":true,"receive":{"amount":1,"item":"heroin_powder"}},"Meth:bagging":{"give":[],"custom":true,"receive":{"amount":5,"item":"meth"}},"CrackRec:cooking":{"give":[{"item":"baking_soda","amount":1},{"item":"cut_coke","amount":1}],"custom":true,"receive":{"amount":1,"item":"crack_rock"}},"Cocaine:powder":{"give":[{"item":"coca_leaf","amount":1}],"custom":true,"receive":{"amount":1,"item":"coke_powder"}},"Heroin:vials":{"give":[{"item":"heroin_powder","amount":1},{"item":"empty_vial","amount":1},{"item":"metal_spoon","keep":true,"amount":1}],"custom":true,"receive":{"amount":1,"item":"heroin_vial"}},"Cocaine:cutting":{"give":[{"item":"coke_powder","amount":1},{"item":"baking_soda","amount":1}],"custom":true,"receive":{"amount":1,"item":"cut_coke"}},"Heroin:syringe":{"give":[{"item":"heroin_vial","amount":1},{"item":"syringe","amount":1}],"custom":true,"receive":{"amount":1,"item":"heroin_syringe"}}}}',
                },
                {
                    id = 29,
                    step = 'Custom:settings',
                    locations = '[]',
                    data = '{"removed":[],"drugs":["Mescaline","MethSteal","CrackRec"]}',
                },
                {
                    id = 33,
                    step = 'Shrooms:pick',
                    locations = '[{"coords":{"z":44.07,"y":3091.5,"x":-1062.99}},{"coords":{"z":45.26,"y":3092.62,"x":-1065.46}},{"coords":{"z":44.32,"y":3086.99,"x":-1062.64}},{"coords":{"z":46.49,"y":3089.03,"x":-1067.08}},{"coords":{"z":45.39,"y":3084.58,"x":-1064.09}},{"coords":{"z":43.84,"y":3090.85,"x":-1062.17}},{"coords":{"z":46.44,"y":3098.87,"x":-1065.17}},{"coords":{"z":46.99,"y":3095.08,"x":-1068.46}},{"coords":{"z":45.96,"y":3098.72,"x":-1053.91}},{"coords":{"z":45.07,"y":3091.46,"x":-1049.73}},{"coords":{"z":46.5,"y":3096.24,"x":-1051.0}}]',
                    data = '{"pickingData":{"time":5000,"anim":{"dict":"mp_arresting","clip":"a_uncuff","flag":49},"disable":{"combat":true,"move":true,"vehicle":true}},"respawnTime":1,"maxGive":2,"icon":"Shroom","targetLabel":"Pick Shrooms","model":"prop_stoneshroom2","progressLabel":"Picking Shrooms","item":"shrooms"}',
                },
                {
                    id = 34,
                    step = 'Mescaline:pick',
                    locations = '[{"coords":{"z":42.41,"y":3380.1,"x":1966.65}},{"coords":{"z":42.6,"y":3375.76,"x":1967.84}},{"coords":{"z":43.03,"y":3369.33,"x":1961.66}},{"coords":{"z":42.79,"y":3372.35,"x":1965.4}},{"coords":{"z":42.67,"y":3378.19,"x":1954.06}},{"coords":{"z":43.2,"y":3370.49,"x":1952.8}},{"coords":{"z":42.27,"y":3388.22,"x":1957.95}},{"coords":{"z":42.46,"y":3377.13,"x":1963.1}},{"coords":{"z":42.48,"y":3391.62,"x":1980.68}},{"coords":{"z":42.41,"y":3390.79,"x":1970.56}},{"coords":{"z":42.98,"y":3371.52,"x":1978.31}},{"coords":{"z":43.04,"y":3366.13,"x":1973.25}},{"coords":{"z":43.21,"y":3367.01,"x":1986.56}},{"coords":{"z":43.15,"y":3355.39,"x":1974.14}},{"coords":{"z":43.81,"y":3354.16,"x":1965.1}},{"coords":{"z":43.57,"y":3360.58,"x":1958.89}}]',
                    data = '{"pickingData":{"time":5000,"anim":{"dict":"mp_arresting","clip":"a_uncuff","flag":49},"disable":{"combat":true,"move":true,"vehicle":true}},"respawnTime":1,"maxGive":2,"icon":"Shroom","targetLabel":"Pick Cactus","model":"prop_cactus_03","progressLabel":"Picking Cacti","item":"cactus_bulb"}',
                },
                {
                    id = 35,
                    step = 'Mescaline:dry',
                    locations = '[{"coords":{"z":32.4,"y":3790.38,"x":2003.72}}]',
                    data = '{"custom":true,"targetIcon":"BriefCase","progress":{"label":"Drying Cactus","time":5000,"disable":{"move":true,"combat":true,"vehicle":true}},"recipe":"Mescaline:dry","anim":{"dict":"mp_arresting","clip":"a_uncuff","flag":49},"targetLabel":"Dry Cactus"}',
                },
                {
                    id = 36,
                    step = 'MethSteal:acetone',
                    locations = '[{"coords":{"x":157.08,"z":31.92,"y":6656.96}}]',
                    data = '{"targetIcon":"BriefCase","progress":{"time":5000,"disable":{"combat":true,"move":true,"vehicle":true},"label":"Stealing Acetone"},"anim":{"flag":49,"dict":"mp_arresting","clip":"a_uncuff"},"targetLabel":"Steal Acetone","custom":true,"recipe":"MethSteal:acetone"}',
                },
                {
                    id = 37,
                    step = 'MethSteal:ephedrine',
                    locations = '[{"coords":{"z":31.51,"y":6181.55,"x":-286.8}}]',
                    data = '{"targetLabel":"Steal Ephedrine","recipe":"MethSteal:ephedrine","targetIcon":"BriefCase","custom":true,"anim":{"dict":"mp_arresting","flag":49,"clip":"a_uncuff"},"progress":{"disable":{"combat":true,"vehicle":true,"move":true},"label":"Stealing Ephedrine","time":5000}}',
                },
            },
        },
    },
}

local storageReady
-- On a blank database the tables appear a few seconds after start; every script that reads them at load waits here first.
function KoraDrugsAwaitStorage()
    if storageReady then
        return true
    end
    local names = {}
    for _, spec in ipairs(KoraDrugsSchema) do
        names[#names + 1] = spec.name
    end
    local ok, err = Kora.sql.awaitTables(names, 60000)
    if not ok then
        return false, err
    end
    storageReady = true
    return true
end
