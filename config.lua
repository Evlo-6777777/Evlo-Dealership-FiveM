DealerCfg = {}

DealerCfg.ShopName = 'Premium Deluxe Motorsport'
DealerCfg.InteractDistance = 2.6
DealerCfg.TestDriveSeconds = 60
DealerCfg.StartingBalance = 250000 -- standalone fallback if no framework balance is hooked

DealerCfg.Npc = {
    model = 'cs_siemonyetarian',
    coords = vector4(-56.82, -1098.76, 26.42, 24.5),
    scenario = 'WORLD_HUMAN_CLIPBOARD'
}

DealerCfg.Showroom = {
    spawn = vector4(-44.18, -1097.22, 26.42, 118.0),
    cam = vector3(-39.15, -1093.65, 27.15),
    lookAt = vector3(-44.18, -1097.22, 26.35),
    exit = vector4(-56.82, -1098.76, 26.42, 24.5)
}

DealerCfg.TestDriveSpawn = vector4(-49.25, -1110.45, 26.44, 68.0)

DealerCfg.Colors = {
    { id = 'white',  hex = '#f4f4f5', primary = 111, secondary = 111 },
    { id = 'black',  hex = '#18181b', primary = 0,   secondary = 0 },
    { id = 'silver', hex = '#71717a', primary = 4,   secondary = 4 },
    { id = 'red',    hex = '#dc2626', primary = 27,  secondary = 27 },
    { id = 'blue',   hex = '#2563eb', primary = 64,  secondary = 64 },
    { id = 'green',  hex = '#16a34a', primary = 53,  secondary = 53 },
    { id = 'gold',   hex = '#d4af37', primary = 158, secondary = 158 }
}

DealerCfg.Categories = {
    { id = 'all',         label = 'All Vehicles' },
    { id = 'sports',      label = 'Sports' },
    { id = 'super',       label = 'Supercars' },
    { id = 'motorcycles', label = 'Motorcycles' },
    { id = 'coupes',      label = 'Coupes & Sedans' }
}

DealerCfg.Vehicles = {
    -- Sports (14)
    { model = 'cypher',       brand = 'Ubermacht',  name = 'Cypher',        category = 'sports', price = 120000, desc = 'Balanced coupe with sharp turn-in and clean street presence.' },
    { model = 'comet6',       brand = 'Pfister',    name = 'Comet S2',      category = 'sports', price = 185000, desc = 'Rear-engine precision built for fast corners.' },
    { model = 'jester4',      brand = 'Dinka',      name = 'Jester RR',     category = 'sports', price = 165000, desc = 'Track-ready tuner coupe with strong mid-range pull.' },
    { model = 'elegy',        brand = 'Annis',      name = 'Elegy RH8',     category = 'sports', price = 95000,  desc = 'All-wheel grip and predictable handling at any speed.' },
    { model = 'vectre',       brand = 'Emperor',    name = 'Vectre',        category = 'sports', price = 148000, desc = 'Refined two-door with a punchy naturally aspirated feel.' },
    { model = 'growler',      brand = 'Pfister',    name = 'Growler',       category = 'sports', price = 158000, desc = 'Compact, agile, and eager off the line.' },
    { model = 'euros',        brand = 'Annis',      name = 'Euros',         category = 'sports', price = 112000, desc = 'Classic Z-silhouette tuned for everyday driving.' },
    { model = 'zr350',        brand = 'Annis',      name = 'ZR350',         category = 'sports', price = 132000, desc = 'Lightweight chassis built for late braking and drifts.' },
    { model = 'calico',       brand = 'Karin',      name = 'Calico GTF',    category = 'sports', price = 142000, desc = 'Quick launch and stable AWD exits.' },
    { model = 'sultanrs',     brand = 'Karin',      name = 'Sultan RS',     category = 'sports', price = 125000, desc = 'Street legend with rally DNA and tight gearing.' },
    { model = 'pariah',       brand = 'Ocelot',     name = 'Pariah',        category = 'sports', price = 240000, desc = 'High top-speed grand tourer built for the highway.' },
    { model = 'italigto',     brand = 'Grotti',     name = 'Itali GTO',     category = 'sports', price = 325000, desc = 'Aggressive aero and instant throttle response.' },
    { model = 'jugular',      brand = 'Ocelot',     name = 'Jugular',       category = 'sports', price = 195000, desc = 'Four-door muscle disguised as a clean executive sedan.' },
    { model = 'coquette4',    brand = 'Invetero',   name = 'Coquette D10',  category = 'sports', price = 215000, desc = 'Low-slung American V8 with sharp steering.' },

    -- Supercars (8)
    { model = 'thrax',        brand = 'Truffade',   name = 'Thrax',         category = 'super',  price = 2325000, desc = 'Flagship hypercar with relentless straight-line speed.' },
    { model = 'krieger',      brand = 'Benefactor', name = 'Krieger',       category = 'super',  price = 2875000, desc = 'All-wheel downforce monster made for clean lap times.' },
    { model = 'emerus',       brand = 'Progen',     name = 'Emerus',        category = 'super',  price = 2750000, desc = 'Razor-sharp turn-in with race-bred suspension.' },
    { model = 'zentorno',     brand = 'Pegassi',    name = 'Zentorno',      category = 'super',  price = 725000,  desc = 'Angular wedge icon that still hits hard.' },
    { model = 't20',          brand = 'Progen',     name = 'T20',           category = 'super',  price = 1650000, desc = 'Active aero and smooth power delivery.' },
    { model = 'xa21',         brand = 'Ocelot',     name = 'XA-21',         category = 'super',  price = 1950000, desc = 'Loud V8 soundtrack paired with effortless grip.' },
    { model = 'tempesta',     brand = 'Pegassi',    name = 'Tempesta',      category = 'super',  price = 1329000, desc = 'Daily-drivable supercar with quick shifts.' },
    { model = 'torero2',      brand = 'Pegassi',    name = 'Torero XO',     category = 'super',  price = 2890000, desc = 'Modern wedge hypercar with extreme top-end pull.' },

    -- Motorcycles (6)
    { model = 'bati',         brand = 'Pegassi',    name = 'Bati 801',      category = 'motorcycles', price = 42000,  desc = 'Lightweight superbike built for weaving through traffic.' },
    { model = 'hakuchou2',    brand = 'Shitzu',     name = 'Hakuchou Drag', category = 'motorcycles', price = 210000, desc = 'Extended wheelbase drag bike with brutal acceleration.' },
    { model = 'shotaro',      brand = 'Nagasaki',   name = 'Shotaro',       category = 'motorcycles', price = 390000, desc = 'Futuristic street machine with razor grip.' },
    { model = 'shinobi',      brand = 'Nagasaki',   name = 'Shinobi',       category = 'motorcycles', price = 185000, desc = 'High-revving sportbike with agile cornering.' },
    { model = 'sanchez',      brand = 'Maibatsu',   name = 'Sanchez',       category = 'motorcycles', price = 18000,  desc = 'Off-road classic ready for Blaine County trails.' },
    { model = 'bf400',        brand = 'Nagasaki',   name = 'BF400',         category = 'motorcycles', price = 32000,  desc = 'Tall dual-sport built for jumps and dirt roads.' },

    -- Coupes & Sedans (4)
    { model = 'sentinel',     brand = 'Ubermacht',  name = 'Sentinel XS',   category = 'coupes', price = 60000, desc = 'Clean German coupe with balanced rear-wheel drive.' },
    { model = 'schafter2',    brand = 'Benefactor', name = 'Schafter',      category = 'coupes', price = 72000, desc = 'Subtle executive sedan with plenty of torque.' },
    { model = 'tailgater2',   brand = 'Obey',       name = 'Tailgater S',   category = 'coupes', price = 85000, desc = 'Modern sport sedan with AWD stability.' },
    { model = 'buffalo4',     brand = 'Bravado',    name = 'Buffalo STX',   category = 'coupes', price = 95000, desc = 'Wide-stance muscle sedan built for the city.' }
}
