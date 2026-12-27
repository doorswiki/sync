-- [[Module:EntitySpawningData]]
-- Data source for entity spawning sections and location entity lists.
-- Edit this module directly; display modules load it with mw.loadData.
--
-- How to add/edit an entity:
--   ['Entity Name'] = {
--       floors = {           -- floors the entity appears in (shown in Floors tab)
--           'The Hotel',
--           'The Mines',
--       },
--       locations = {        -- specific locations/rooms (shown in Locations tab)
--           'The Library',
--       },
--       visions = {          -- visions/modes the entity appears in (shown in Visions tab)
--           'Super Hard Mode',
--       },
--   },
--
-- An entry can also carry a tooltip note, written as a table:
--   floors = {
--       'Lobby',
--       { 'The Backdoor', tooltip = 'Only appears in The Backdoor after ...' },
--   },
-- The note is shown in the tooltip under the default message, and a [?]
-- marker is shown next to the name.
--
-- Notes:
--   * Use exact page names as they appear on the wiki.
--   * Only include fields that apply; empty/unused fields can be omitted.
--   * Floors should usually be from the canonical list below.
--   * Visions should usually be from visionNames below.


local entities = {
	['A-120'] = {
		visions = {
			'The Rooms',
			'Chaos Mode'
		},
	},
	['A-60'] = {
		visions = {
			'The Rooms',
			'Chaos Mode'
		},
	},
	['A-90'] = {
		visions = {
			'The Rooms',
			'Trick or Treat',
			'BATTLE Mode',
			'Chaos Mode'
		},
	},
	['AR0xMBUSH'] = {
		floors = {
			'The Backdoor',
			'The Hotel',
			'The Archives',
			'The Outdoors',
			'The Mines',
			'The Stairwell'
		},
		locations = {
			'The Hotel',
			'The Mines',
			'The Backdoor',
			'The Outdoors',
			'The Archives',
			'The Stairwell'
		},
		visions = {
			'The Rooms',
			'Retro Mode',
			'Trick or Treat',
			'Cringle\'s Workshop',
			'Endless Mode',
			'Rush Mode',
			'The Candy Vault',
			'Daily Runs',
			'Chaos Mode'
		},
	},
	['Alma'] = {
		floors = {
			'The Archives'
		},
		locations = {
			'Sector Exits',
			'Z-50',
			'Metro Station',
			'Post-Mail Room'
		},
		visions = {
			{'The Candy Vault',
				 tooltip = 'Reskinned as [[Maid Alma]]' }
		},
	},
	['Ambush'] = {
		floors = {
			'The Hotel',
			'The Mines'
		},
		locations = {
			'The Hotel',
			'The Mines',
			'The Basements',
			'The Sewers',
			'The Railway Station',
			'The Ruins'
		},
		visions = {
			{'Retro Mode',
			 tooltip = 'Reskinned as [[Retro Ambush]]' },
			'Hotel-',
			'BATTLE Mode',
			{'Rush Mode',
			 tooltip = 'Reskinned as [[Rush Ambush]]' },
			'Super Hard Mode',
			{'Cringle\'s Workshop',
			 tooltip = 'Reskinned as [[Frozen Ambush]]' },
			'Daily Runs',
			'Chaos Mode'
		},
	},
	['Bash'] = {
		floors = {
			'The Archives'
		},
	},
	['Bat Caw'] = {
		visions = {
			{'Trick or Treat',
				 tooltip = 'As reskin of [[Caw]]' }
		},
	},
	['Blitz'] = {
		floors = {
			'The Backdoor'
		},
		visions = {
			'Trick or Treat',
			'BATTLE Mode',
			'Rush Mode',
			'Daily Runs',
			'Chaos Mode'
		},
	},
	['Bob'] = {
		floors = {
			'The Hotel',
			'The Mines'
		},
		locations = {
			'The Hotel',
			'Jeff Shop',
			'The Mines',
			'The Sewers',
			'The Ruins'
		},
		visions = {
			'Retro Mode',
			'The Candy Vault',
			'Super Hard Mode',
			'Chaos Mode'
		},
	},
	['Bramble'] = {
		floors = {
			'The Outdoors'
		},
		locations = {
			'The Hedge Maze'
		},
		visions = {
			'Chaos Mode'
		},
	},
	['Butler Honcho'] = {
		visions = {
			{'The Candy Vault',
				 tooltip = 'As reskin of [[Honcho]]' }
		},
	},
	['Caw'] = {
		floors = {
			'The Outdoors'
		},
		locations = {
			'The Small Courtyard'
		},
		visions = {
			{'Trick or Treat',
			 tooltip = 'Reskinned as [[Bat Caw]]' },
			'The Candy Vault'
		},
	},
	['Chair Talker'] = {
		visions = {
			'Super Hard Mode'
		},
	},
	['Charles'] = {
		floors = {
			{'The Hotel',
			 tooltip = 'Only if brought' },	
			{'The Archives',
			tooltip = 'Only if brought' },
			{'The Outdoors',
			tooltip = 'Only if brought' },
			'The Mines',
			{'The Stairwell' ,
			 tooltip = 'Only if brought' }
		},
		locations = {
			'The Courtyard',
			'The Library',
			'The Reception',
			'The Electrical Room',
			'The Grand Hallway',
			'The Hotel',
			'The Greenhouse',
			'The Infirmary',
			'Jeff Shop',
			'The Mines',
			'The Basements',
			'The Dining Hall',
			'The Ruins'
		},
	},
	['Chef Cobbler'] = {
		visions = {
			{'The Candy Vault',
				 tooltip = 'As reskin of [[Cobbler]]' }
		},
	},
	['Cobbler'] = {
		floors = {
			'The Stairwell'
		},
		locations = {
			'Cobbler\'s Shop',
			'The Beginning Staircase',
			'Depot Stations'
		},
		visions = {
			{'The Candy Vault',
				 tooltip = 'Reskinned as [[Chef Cobbler]]' }
		},
	},
	['Creak'] = {
		floors = {
			'The Stairwell'
		},
		locations = {
			'Cobbler\'s Shop',
			'The Beginning Staircase',
			'Depot Stations'
		},
		visions = {
			{'The Candy Vault',
				 tooltip = 'Reskinned as [[Sir Abe C. II]]' }
		},
	},
	['Cringle'] = {
		visions = {
			'Cringle\'s Workshop',
			{'The Candy Vault',
				 tooltip = 'Reskinned as [[Gween Cringle]]' }
		},
	},
	['Crying Girl'] = {
		visions = {
			'Super Hard Mode'
		},
	},
	['Custom Entities'] = {
		floors = {
			'The Backdoor',
			'The Hotel',
			'The Archives',
			'The Outdoors',
			'The Mines',
			'The Stairwell'
		},
	},
	['Dam Seek'] = {
		floors = {
			'The Mines'
		},
	},
	['Drakobloxxers'] = {
		visions = {
			'Retro Mode',
			'Chaos Mode'
		},
	},
	['Dread'] = {
		floors = {
			'The Hotel',
			'The Mines'
		},
		locations = {
			'The Courtyard',
			'The Library',
			'The Electrical Room',
			'The Grand Hallway',
			'The Hotel',
			'The Greenhouse',
			'The Infirmary',
			'Jeff Shop',
			'The Mines',
			'The Basements',
			'The Nest',
			'The Sewers',
			'The Shafts',
			'The Caverns',
			'The Adit',
			'The Dining Hall',
			'The Railway Station',
			'The Woods',
			'The Sewage Pipes',
			'The Dam',
			'The Bridges',
			'The Ruins'
		},
		visions = {
			'Trick or Treat',
			'BATTLE Mode',
			'Cringle\'s Workshop',
			{'Rush Mode',
			 tooltip = 'Reskinned as [[Rush Dread]]' },
			'Daily Runs',
			'Chaos Mode'
		},
	},
	['Drone'] = {
		floors = {
			'The Archives'
		},
		locations = {
			'The Mail Room',
			'Post-Mail Room'
		},
		visions = {
			{'The Candy Vault',
			 tooltip = 'Reskinned as [[Treaters]]' },
			{'Trick or Treat',
				 tooltip = 'Reskinned as [[Treaters]]' }
		},
	},
	['Dupe'] = {
		floors = {
			'The Hotel',
			'The Mines'
		},
		locations = {
			'The Hotel',
			'The Greenhouse',
			'The Mines',
			'The Sewers',
			'The Railway Station'
		},
		visions = {
			'Trick or Treat',
			'BATTLE Mode',
			{'Rush Mode',
			 tooltip = 'Reskinned as [[Rush Dupe]]' },
			'Daily Runs',
			'Chaos Mode'
		},
	},
	['Egocentric Portrait'] = {
		visions = {
			{'The Candy Vault',
				 tooltip = 'As reskin of [[Portrait]]' }
		},
	},
	['El Goblino'] = {
		floors = {
			'The Hotel',
			'The Mines'
		},
		locations = {
			'The Hotel',
			'Jeff Shop',
			'The Mines',
			'The Sewers',
			'The Ruins'
		},
		visions = {
			{'Retro Mode',
			 tooltip = 'Reskinned as [[Retro El Goblino]]' },
			'The Candy Vault',
			'Super Hard Mode',
			'Chaos Mode'
		},
	},
	['Eyes'] = {
		floors = {
			'The Hotel',
			'The Mines'
		},
		locations = {
			'The Courtyard',
			'The Grand Hallway',
			'The Hotel',
			'The Greenhouse',
			'The Infirmary',
			'The Mines',
			'The Basements',
			'The Sewers',
			'The Railway Station',
			'The Ruins'
		},
		visions = {
			{'Retro Mode',
			 tooltip = 'Reskinned as [[Retro Eyes]]' },
			'Trick or Treat',
			'Hotel-',
			'BATTLE Mode',
			'Rush Mode',
			'The Candy Vault',
			'Super Hard Mode',
			'Daily Runs',
			'Chaos Mode'
		},
	},
	['Eyestalk'] = {
		floors = {
			'The Outdoors'
		},
		locations = {
			'The Clearing'
		},
	},
	['Fih'] = {
		floors = {
			'The Archives'
		},
		locations = {
			'Sector Entrance'
		},
	},
   ['Flies'] = {
       floors = {
           'The Hotel',
           'The Mines',
           'The Archives',
           'The Outdoors',
           'The Stairwell'
       },
       visions = {
           'The Candy Vault',
           'Cringle\'s Workshop',
			'Trick or Treat',
			'Super Hard Mode',
			'Rush Mode',
			'Daily Runs',
			'Chaos Mode',
			'BATTLE Mode'
       },
   },
	['Forget-Me-Not'] = {
		floors = {
			'The Archives'
		},
		locations = {
			'Metro Station'
		},
	},
	['Frozen Ambush'] = {
		visions = {
			{'Cringle\'s Workshop',
				 tooltip = 'As rework of [[Ambush]]' }
		},
	},
	['Giggle'] = {
		floors = {
			'The Mines'
		},
		locations = {
			'The Mines',
			'The Sewers',
			'The Railway Station'
		},
		visions = {
			'BATTLE Mode',
			'The Candy Vault',
			'Daily Runs',
			'Chaos Mode'
		},
	},
	['Glitch'] = {
		floors = {
			'The Backdoor',
			'The Hotel',
			'The Archives',
			'The Outdoors',
			'The Mines',
			'The Stairwell'
		},
		locations = {
			'Elevator',
			'The Courtyard',
			'The Library',
			'The Reception',
			'The Electrical Room',
			'The Grand Hallway',
			'The Hotel',
			'The Greenhouse',
			'The Infirmary',
			'Jeff Shop',
			'The Mines',
			'The Basements',
			'The Nest',
			'The Sewers',
			'The Shafts',
			'The Caverns',
			'The Adit',
			'The Dining Hall',
			'The Railway Station',
			'The Sewage Pipes',
			'The Bridges',
			'The Ruins',
			'The Small Courtyard'
		},
		visions = {
			'The Rooms',
			'Retro Mode',
			'Super Hard Mode',
			'Trick or Treat',
			'Hotel-',
			'BATTLE Mode',
			'Cringle\'s Workshop',
			'Endless Mode',
			'Rush Mode',
			'The Candy Vault',
			'Daily Runs',
			'Chaos Mode'
		},
	},
	['Gloombat'] = {
		floors = {
			'The Mines'
		},
		locations = {
			'The Mines',
			'The Sewers',
			'The Railway Station'
		},
		visions = {
			'Daily Runs',
			'Chaos Mode'
		},
	},
	['Grampy'] = {
		floors = {
			'The Outdoors'
		},
		locations = {
			'The Mill'
		},
		visions = {
			{'Trick or Treat',
			 tooltip = 'Reskinned as [[Witch Grampy]]' },
			{'The Candy Vault',
				 tooltip = 'Reskinned as [[Scarfless Grampy]]' }
		},
	},
	['Greed'] = {
		visions = {
			'Super Hard Mode'
		},
	},
	['Grumble'] = {
		floors = {
			'The Mines'
		},
		locations = {
			'The Mines',
			'The Nest'
		},
	},
	['Gween Cringle'] = {
		visions = {
			{'The Candy Vault',
				 tooltip = 'As reskin of [[Cringle]]' }
		},
	},
	['Halt'] = {
		floors = {
			'The Hotel',
			'The Mines'
		},
		locations = {
			'The Hotel',
			'The Mines',
			'The Dining Hall',
			'The Bridges'
		},
		visions = {
			'Hotel-',
			'Rush Mode',
			'Daily Runs',
			'Chaos Mode'
		},
	},
	['Haste'] = {
		floors = {
			'The Backdoor'
		},
		locations = {
			'The Rear Entryway',
			'The Vestibule'
		},
	},
	['Healed Groundskeeper'] = {
		visions = {
			{'The Candy Vault',
				 tooltip = 'As reskin of [[The Groundskeeper]]' }
		},
	},
	['Hide'] = {
		floors = {
			'The Hotel',
			'The Mines'
		},
		locations = {
			'The Library',
			'The Electrical Room',
			'The Grand Hallway',
			'The Hotel',
			'The Greenhouse',
			'The Infirmary',
			'The Mines',
			'The Nest',
			'The Sewers',
			'The Shafts',
			'The Adit',
			'The Railway Station',
			'The Sewage Pipes',
			'The Dam',
			'The Bridges',
			'The Ruins'
		},
		visions = {
			'Trick or Treat',
			'Hotel-',
			'BATTLE Mode',
			'Rush Mode',
			'The Candy Vault',
			'Super Hard Mode',
			'Cringle\'s Workshop',
			'Endless Mode',
			'Daily Runs',
			'Chaos Mode'
		},
	},
	['Hijack'] = {
		floors = {
			'The Stairwell'
		},
		visions = {
			{'The Candy Vault',
				 tooltip = 'Reskinned as [[Sadako Hijack]]' }
		},
	},
	['Honcho'] = {
		floors = {
			'The Archives'
		},
		locations = {
			'Executive Office',
			'The Mail Room',
			'Post-Mail Room',
			'Z-50',
		},
		visions = {
			{'The Candy Vault',
				 tooltip = 'Reskinned as [[Butler Honcho]]' }
		},
	},
	['Jack'] = {
		floors = {
			'The Hotel',
			'The Mines'
		},
		locations = {
			'The Courtyard',
			'The Library',
			'The Grand Hallway',
			'The Hotel',
			'The Greenhouse',
			'The Infirmary',
			'Jeff Shop',
			'The Mines',
			'The Basements',
			'The Nest',
			'The Sewers',
			'The Shafts',
			'The Caverns',
			'The Adit',
			'The Dining Hall',
			'The Railway Station',
			'The Sewage Pipes',
			'The Bridges',
			'The Ruins'
		},
		visions = {
			{'Super Hard Mode',
			 tooltip = 'Reskinned as [[Soyjack]]' },
			{'Trick or Treat',
			 tooltip = 'Reskinned as [[Jack-o\'-Lantern]]' },
			'Hotel-',
			'BATTLE Mode',
			{'Rush Mode',
			 tooltip = 'Reskinned as [[Rush Jack]]' },
			'The Candy Vault',
			'Cringle\'s Workshop',
			'Endless Mode',
			'Daily Runs',
			'Chaos Mode'
		},
	},
	['Jack-o\'-Lantern'] = {
		visions = {
			{'Trick or Treat',
				 tooltip = 'As reskin of [[Jack]]' }
		},
	},
	['Jeep Seek'] = {
		visions = {
			{'Super Hard Mode',
				 tooltip = 'As reskin of [[Seek]]' }
		},
	},
	['Jeff'] = {
		floors = {
			'The Hotel',
			'The Mines'
		},
		locations = {
			'The Hotel',
			'Jeff Shop',
			'The Mines',
			'The Sewers',
			'The Ruins'
		},
		visions = {
			{'Retro Mode',
			 tooltip = 'Reskinned as [[Retro Jeff]]'},
			'Super Hard Mode',
			'Chaos Mode'
		},
	},
	['Jeff the Killer'] = {
		visions = {
			'Super Hard Mode',
			'Chaos Mode'
		},
	},
	['John Doe Figure'] = {
		visions = {
			{'Super Hard Mode',
			 	 tooltip = 'As reskin of [[The Figure]]' }
		},
	},
	['Krampus Figure'] = {
		visions = {
			{'Cringle\'s Workshop',
			 	 tooltip = 'As reskin of [[The Figure]]' }
		},
	},
	['Lil Treat'] = {
		visions = {
			'The Candy Vault'
		},
	},
	['Lookman'] = {
		floors = {
			'The Backdoor'
		},
		visions = {
			'Trick or Treat',
			'BATTLE Mode',
			{'Rush Mode',
			 tooltip = 'Reskinned as [[Rush Lookman]]' },
			'The Candy Vault',
			'Daily Runs',
			'Chaos Mode'
		},
	},
	['Louie'] = {
		floors = {
			'The Mines'
		},
		locations = {
			'Jeff Shop',
			'The Mines',
			'The Nest',
			'The Sewers',
			'The Woods',
			'The Dam'
		},
		visions = {
			'Rush Mode',
			'Daily Runs'
		},
	},
	['Maid Alma'] = {
		visions = {
			{'The Candy Vault',
			 	 tooltip = 'As reskin of [[Alma]]' }
		},
	},
	['Mandrake'] = {
		floors = {
			'The Outdoors'
		},
		locations = {
			'The Small Courtyard'
		},
		visions = {
			{'Trick or Treat',
			 tooltip = 'Reskinned as [[Pumpdrake]]' }
		},
	},
	['Meld'] = {
		floors = {
			'The Stairwell'
		},
		locations = {
			'Depot Stations'
		},
		visions = {
			'The Candy Vault'
		},
	},
	['Monument'] = {
		floors = {
			'The Outdoors'
		},
		visions = {
			'Trick or Treat'
		},
	},
	['Moonlight'] = {
		floors = {
			'Lobby',
			'The Hotel',
			'The Mines'
		},
		locations = {
			'The Courtyard',
			'The Library',
			'The Reception',
			'The Electrical Room',
			'The Grand Hallway',
			'The Hotel',
			'The Greenhouse',
			'The Infirmary',
			'The Mines',
			'The Basements',
			'The Nest',
			'The Sewers',
			'The Shafts',
			'The Caverns',
			'The Adit',
			'The Dining Hall',
			'The Railway Station',
			'The Woods',
			'The Sewage Pipes',
			'The Dam',
			'The Bridges',
			'Mid-Run Rift',
			'The Ruins'
		},
		visions = {
			'Trick or Treat',
			'Hotel-',
			'BATTLE Mode',
			'Rush Mode',
			'The Candy Vault',
			'Super Hard Mode',
			'Retro Mode',
			'Endless Mode',
			'Daily Runs',
			'Chaos Mode'
		},
	},
	['Noise'] = {
		floors = {
			'The Stairwell'
		},
		locations = {
			'Depot Stations'
		},
		visions = {
			{'The Candy Vault',
			 	 tooltip = 'Reskinned as [[Sadako Noise]]' }
		},
	},
	['Noob Figure'] = {
		visions = {
			{'Super Hard Mode',
			 	 tooltip = 'As reskin of [[The Figure]]' }
		},
	},
	['Pink Light'] = {
		visions = {
			'Super Hard Mode'
		},
	},
	['Portrait'] = {
		floors = {
			{'The Hotel',
			 tooltip = 'Only if beckoned or if transported from The Archives' },
			'The Archives',
			{'The Outdoors',
			 tooltip = 'Only if beckoned or if transported from The Archives' },
			{'The Mines',
			 tooltip = 'Only if beckoned or if transported from The Archives' },
			{'The Stairwell',
				 tooltip = 'Only if beckoned or if transported from The Archives' }
		},
		locations = {
			'The Courtyard',
			'The Library',
			'The Reception',
			'The Electrical Room',
			'The Grand Hallway',
			'The Hotel',
			'The Greenhouse',
			'The Infirmary',
			'Jeff Shop',
			'The Mines',
			'The Basements',
			'The Dining Hall',
			'The Ruins',
			'Sector Exits',
			'Archival Storage',
			'Z-50',
			'Metro Station'
		},
		visions = {
			'Trick or Treat',
			{'The Candy Vault',
				 tooltip = 'Reskinned as [[Egocentric Portrait]]' }
		},
	},
	['Princess Sally'] = {
		visions = {
			{'Trick or Treat',
				 tooltip = 'As reskin of [[Sally]]' }
		},
	},
	['Pumpdrake'] = {
		visions = {
			{'Trick or Treat',
				 tooltip = 'As reskin of [[Mandrake]]' }
		},
	},
	['Pumpkin Stem'] = {
		visions = {
			{'The Candy Vault',
				 tooltip = 'As reskin of [[Stem]]' }
		},
	},
	['Queen Grumble'] = {
		floors = {
			'The Mines'
		},
		locations = {
			'The Mines',
			'The Nest',
			'The Sewers',
			'The Caverns',
			'The Woods',
			'The Sewage Pipes'
		},
	},
	['RNIUSHCg=='] = {
		floors = {
			'The Backdoor',
			'The Hotel',
			'The Archives',
			'The Outdoors',
			'The Mines',
			'The Stairwell'
		},
		locations = {
			'The Hotel',
			'The Mines',
			'The Backdoor',
			'The Outdoors',
			'The Archives',
			'The Stairwell'
		},
		visions = {
			'The Rooms',
			'Retro Mode',
			'Trick or Treat',
			'Cringle\'s Workshop',
			'Endless Mode',
			'Rush Mode',
			'The Candy Vault',
			'Daily Runs',
			'Chaos Mode'
		},
	},
	['Ransom'] = {
		floors = {
			'The Archives',
			'The Stairwell'
		},
		locations = {
			'Archival Storage',
		},
		visions = {
			'The Candy Vault'
		},
	},
	['Red Light'] = {
		floors = {
			'The Hotel',
			'The Mines',
			'Floor 3'
		},
		locations = {
			'Floor 3'
		},
	},
	['Retro Ambush'] = {
		visions = {
			{'Retro Mode',
				 tooltip = 'As reskin of [[Ambush]]' }
		},
	},
	['Retro Bob'] = {
		visions = {
			{'Retro Mode',
				 tooltip = 'As reskin of [[Bob]]' }
		},
	},
	['Retro El Goblino'] = {
		visions = {
			{'Retro Mode',
				 tooltip = 'As reskin of [[El Goblino]]' }
		},
	},
	['Retro Eyes'] = {
		visions = {
			{'Retro Mode',
				 tooltip = 'As reskin of [[Eyes]]' }
		},
	},
	['Retro Figure'] = {
		visions = {
			{'Retro Mode',
				 tooltip = 'As reskin of [[The Figure]]' }
		},
	},
	['Retro Jeff'] = {
		visions = {
			{'Retro Mode',
				 tooltip = 'As reskin of [[Jeff]]' }
		},
	},
	['Retro Rush'] = {
		visions = {
			{'Retro Mode',
				 tooltip = 'As reskin of [[Rush]]' }
		},
	},
	['Retro Screech'] = {
		visions = {
			{'Retro Mode',
				 tooltip = 'As reskin of [[Screech]]' }
		},
	},
	['Revenant Interface Program'] = {
		visions = {
			'The Candy Vault'
		},
	},
	['Rush'] = {
		floors = {
			'The Hotel',
			'The Mines'
		},
		locations = {
			'The Hotel',
			'The Greenhouse',
			'The Mines',
			'The Basements',
			'The Sewers',
			'The Railway Station',
			'The Ruins'
		},
		visions = {
			{'Retro Mode',
			 tooltip = 'Reskinned as [[Retro Rush]]' },
			{'Super Hard Mode',
			 tooltip = 'Usually reskinned as [[Rush Clones]], but can still appear normally' },
			'Trick or Treat',
			'Hotel-',
			'BATTLE Mode',
			'Rush Mode',
			'Daily Runs',
			'Chaos Mode'
		},
	},
	['Rush Ambush'] = {
		visions = {
			{'Rush Mode',
				 tooltip = 'As reskin of [[Ambush]]' }
		},
	},
	['Rush Blitz'] = {
		visions = {
			{'Rush Mode',
				 tooltip = 'As reskin of [[Blitz]]' }
		},
	},
	['Rush Clones'] = {
		visions = {
			{'Super Hard Mode',
			 tooltip = 'As reskin of [[Rush]]' },
			'Chaos Mode'
		},
	},
	['Rush Dread'] = {
		visions = {
			{'Rush Mode',
				 tooltip = 'As reskin of [[Dread]]' }
		},
	},
	['Rush Dupe'] = {
		visions = {
			{'Rush Mode',
				 tooltip = 'As reskin of [[Dupe]]' }
		},
	},
	['Rush Eyes'] = {
		visions = {
			{'Rush Mode',
				 tooltip = 'As reskin of [[Eyes]]' }
		},
	},
	['Rush Figure'] = {
		visions = {
			{'Rush Mode',
				 tooltip = 'As reskin of [[The Figure]]' }
		},
	},
	['Rush Halt'] = {
		visions = {
			{'Rush Mode',
				 tooltip = 'As reskin of [[Halt]]' }
		},
	},
	['Rush Jack'] = {
		visions = {
			{'Rush Mode',
				 tooltip = 'As reskin of [[Jack]]' }
		},
	},
	['Rush Lookman'] = {
		visions = {
			{'Rush Mode',
				 tooltip = 'As reskin of [[Lookman]]' }
		},
	},
	['Rush Sally'] = {
		visions = {
			{'Rush Mode',
				 tooltip = 'As reskin of [[Sally]]' }
		},
	},
	['Rush Screech'] = {
		visions = {
			{'Rush Mode',
				 tooltip = 'As reskin of [[Screech]]' }
		},
	},
	['Rush Seek'] = {
		visions = {
			{'Rush Mode',
				 tooltip = 'As reskin of [[Seek]]' }
		},
	},
	['Rush Timothy'] = {
		visions = {
			{'Rush Mode',
				 tooltip = 'As reskin of [[Timothy]]' }
		},
	},
	['Rushing Light'] = {
		visions = {
			'Rush Mode'
		},
	},
	['SCJVEREECH'] = {
		floors = {
			'The Backdoor',
			'The Hotel',
			'The Archives',
			'The Outdoors',
			'The Mines',
			'The Stairwell'
		},
		locations = {
			'The Hotel',
			'The Mines',
			'The Backdoor',
			'The Outdoors',
			'The Archives',
			'The Stairwell'
		},
		visions = {
			'The Rooms',
			'Retro Mode',
			'Trick or Treat',
			'Cringle\'s Workshop',
			'Endless Mode',
			'Rush Mode',
			'The Candy Vault',
			'Daily Runs',
			'Chaos Mode'
		},
	},
	['Sadako Hijack'] = {
		visions = {
			{'The Candy Vault',
				 tooltip = 'As reskin of [[Hijack]]' }
		},
	},
	['Sadako Noise'] = {
		visions = {
			{'The Candy Vault',
				 tooltip = 'As reskin of [[Noise]]' }
		},
	},
	['Sally'] = {
		floors = {
			'The Hotel'
		},
		locations = {
			'The Hotel',
			'The Greenhouse',
			'The Infirmary',
			'The Basements',
			'The Ruins'
		},
		visions = {
			{'Trick or Treat',
			 tooltip = 'Reskinned as [[Princess Sally]]' },
			'Hotel-',
			{'Rush Mode',
			 tooltip = 'Reskinned as [[Rush Sally]]' },
			{'The Candy Vault',
			 tooltip = 'Reskinned as [[Scarfed Sally]]' },
			'Daily Runs',
			'Chaos Mode'
		},
	},
	['Scarfed Sally'] = {
		visions = {
			{'The Candy Vault',
				 tooltip = 'As reskin of [[Sally]]' }
		},
	},
	['Scarfless Grampy'] = {
		visions = {
			{'The Candy Vault',
				 tooltip = 'As reskin of [[Grampy]]' }
		},
	},
	['Screech'] = {
		floors = {
			'The Hotel',
			'The Mines'
		},
		locations = {
			'The Grand Hallway',
			'The Hotel',
			'The Greenhouse',
			'The Mines',
			'The Basements',
			'The Nest',
			'The Sewers',
			'The Shafts',
			'The Railway Station',
			'The Ruins'
		},
		visions = {
			{'Retro Mode',
			 tooltip = 'Reskinned as [[Retro Screech]]' },
			'Trick or Treat',
			'Hotel-',
			'BATTLE Mode',
			{'Cringle\'s Workshop',
			 tooltip = 'Reskinned as [[Subzero Screech]]' },
			{'Rush Mode',
			 tooltip = 'Reskinned as [[Rush Screech]]' },
			'The Candy Vault',
			'Super Hard Mode',
			'Daily Runs',
			'Chaos Mode'
		},
	},
	['Scribbles'] = {
		floors = {
			'The Archives'
		},
	},
	['Seek'] = {
		floors = {
			'The Lobby',
			'The Hotel',
			'The Mines'
		},
		locations = {
			'The Electrical Room',
			'The Grand Hallway',
			'The Hotel',
			'The Mines',
			'The Sewers',
			'The Caverns',
			'The Woods',
			'The Sewage Pipes',
			'The Dam'
		},
		visions = {
			{'Super Hard Mode',
			 tooltip = 'Reskinned as [[Jeep Seek]]' },
			'Hotel-',
			{'Cringle\'s Workshop',
			 tooltip = 'Reskinned as [[Snow Seek]]' },
			{'Rush Mode',
			 tooltip = 'Reskinned as [[Rush Seek]]' },
			'Chaos Mode',
			{'Retro Mode',
				 tooltip = 'Reworked as [[Seeking Wall]]' }
		},
	},
	['Seek Eyes'] = {
		floors = {
			'The Hotel',
			'The Mines'
		},
		visions = {
			'Hotel-',
			'Super Hard Mode',
			{'Cringle\'s Workshop',
			 tooltip = 'Reskinned as [[Snow Seek]]' },
			'Chaos Mode',
			{'Rush Mode',
			 tooltip = 'Reskinned as [[Rush Seek]]' }
		},
	},
	['Seek Hands'] = {
		floors = {
			'The Hotel',
			'The Mines'
		},
		locations = {
			'The Grand Hallway',
			'The Dam'
		},
		visions = {
			'Super Hard Mode',
			'Hotel-',
			'Rush Mode',
			'Chaos Mode'
		},
	},
	['Seek Sludge'] = {
		floors = {
			'The Mines'
		},
		locations = {
			'The Dam'
		},
	},
	['Seek Worm'] = {
		floors = {
			'The Mines'
		},
		locations = {
			'The Dam'
		},
	},
	['Seeking Wall'] = {
		visions = {
			{'Retro Mode',
				 tooltip = 'As rework of [[Seek]]' }
		},
	},
	['Sir Abe C. II'] = {
		visions = {
			{'The Candy Vault',
				 tooltip = 'As reskin of [[Creak]]' }
		},
	},
	['Snare'] = {
		floors = {
			'The Hotel',
			'The Outdoors'
		},
		locations = {
			'The Courtyard',
			'The Hotel',
			'The Greenhouse',
			'The Mines',
			'The Small Courtyard',
			'The Clearing'
		},
		visions = {
			'Trick or Treat',
			'BATTLE Mode',
			'The Candy Vault',
			'Daily Runs',
			'Chaos Mode'
		},
	},
	['Snow Seek'] = {
		visions = {
			{'Cringle\'s Workshop',
				 tooltip = 'As reskin of [[Seek]]' }
		},
	},
	['Socker'] = {
		visions = {
			'The Candy Vault'
		},
	},
	['Soyjack'] = {
		visions = {
			{'Super Hard Mode',
				 tooltip = 'As reskin of [[Jack]]' }
		},
	},
	['Starlight'] = {
		floors = {
			'Lobby',
			'The Backdoor',
			'The Hotel',
			'The Archives',
			'The Outdoors',
			'The Mines',
			'The Stairwell'
		},
		locations = {
			'Elevator',
			'The Reception',
			'The Electrical Room',
			'The Hotel',
			'The Greenhouse',
			'The Mines',
			'The Sewers',
			'The Adit',
			'The Waiting Room',
			'The Woods',
			'Mid-Run Rift',
			'The Ruins',
			'The Mail Room',
			'The Rear Entryway',
			'The Vestibule',
			'Sector Exits',
			'Archival Storage',
			'Z-50',
			'Cobbler\'s Shop',
			'Post-Mail Room'
		},
		visions = {
			{'The Rooms',
			tooltip = 'Only appears in The Waiting Room, creating the portal'},
			'Trick or Treat',
			'The Candy Vault',
			'Super Hard Mode',
			'BATTLE Mode',
		},
	},
	['Stem'] = {
		floors = {
			{ 'The Hotel',
			 tooltip = 'Only if brought' },
			{ 'The Archives',
			 tooltip = 'Only if brought' },
			{ 'The Outdoors',
			 tooltip = 'Only if brought' },
			{ 'The Mines',
			 tooltip = 'Only if brought' },
			'The Stairwell'
			
		},
		locations = {
			'Cobbler\'s Shop',
			'Depot Stations'
		},
		visions = {
			{'The Candy Vault',
				 tooltip = 'Reskinned as [[Pumpkin Stems]]' }
		},
	},
	['Subspace Tripmine'] = {
		visions = {
			{'Super Hard Mode',
				 tooltip = 'As rework of [[Dupe]]' }
		},
	},
	['Subzero Screech'] = {
		visions = {
			{'Cringle\'s Workshop',
				 tooltip = 'As reskin of [[Screech]]' }
		},
	},
	['Surge'] = {
		floors = {
			'The Outdoors'
		},
		visions = {
			'Trick or Treat'
		},
	},
	['Teller'] = {
		floors = {
			'The Archives'
		},
	},
	['The Figure'] = {
		floors = {
			'The Hotel',
			'The Mines'
		},
		locations = {
			'The Library',
			'The Electrical Room',
			'The Hotel',
			'The Mines',
			'The Sewers',
			'The Shafts'
		},
		visions = {
			{'Super Hard Mode',
			 tooltip = 'Reskinned as [[Noob Figure]] and [[John Doe Figure]]' },
			'Hotel-',
			{'Retro Mode',
			 tooltip = 'Reskinned as [[Retro Figure]]' },
			{'Cringle\'s Workshop',
			 tooltip = 'Reskinned as [[Krampus Figure]]' },
			{'Rush Mode',
			 tooltip = 'Reskinned as [[Rush Figure]]' },
			'Daily Runs',
			'Chaos Mode'
		},
	},
	['The Grimkeeper'] = {
		visions = {
			{'Trick or Treat',
				 tooltip = 'As reskin of [[The Groundskeeper]]' }
		},
	},
	['The Groundskeeper'] = {
		floors = {
			'The Outdoors'
		},
		locations = {
			'The Clearing',
			'The Hedge Maze'
		},
		visions = {
			{'Trick or Treat',
			 tooltip = 'Reskinned as [[The Grimkeeper]]' },
			{'The Candy Vault',
			 tooltip = 'Reskinned as [[Healed Groundskeeper]]' },
			'Chaos Mode'
		},
	},
	['The World Lotus'] = {
		floors = {
			'The Hotel',
			{'The Archives',
			 tooltip = 'Only if the player rebirths' },
			'The Outdoors',
			'The Mines',
			{'The Stairwell',
			 tooltip = 'Only if the player rebirths' }
		},
		locations = {
			'The Courtyard',
			'The Hotel',
			'Jeff Shop',
			'The Mines',
			'The Hedge Maze'
		},
		visions = {
			 {'Trick or Treat',
				 tooltip = 'Reskinned as [[The World Pumpkin]]' }
		},
	},
	['The World Pumpkin'] = {
		visions = {
			{'Trick or Treat',
				 tooltip = 'As reskin of [[The World Lotus]]' }
		},
	},
	['Timothy'] = {
		floors = {
			'The Hotel',
			'The Mines'
		},
		locations = {
			'The Library',
			'The Reception',
			'The Grand Hallway',
			'The Hotel',
			'The Infirmary',
			'Jeff Shop',
			'The Mines',
			'The Basements',
			'The Nest',
			'The Sewers',
			'The Shafts',
			'The Caverns',
			'The Adit',
			'The Dining Hall',
			'The Railway Station',
			'The Sewage Pipes',
			'The Dam',
			'The Bridges',
			'The Ruins'
		},
		visions = {
			'Trick or Treat',
			'Hotel-',
			'Cringle\'s Workshop',
			{'Rush Mode',
			 tooltip = 'Reskinned as [[Rush Timothy]]' },
			'The Candy Vault',
			'Super Hard Mode',
			'Endless Mode',
			'Daily Runs',
			'Chaos Mode'
		},
	},
	['Treaters'] = {
		visions = {
			{'Trick or Treat',
			 tooltip = 'As reskin of [[Drones]]' },
			{'The Candy Vault',
				 tooltip = 'As reskin of [[Drones]]' }
		},
	},
	['Void'] = {
		floors = {
			'The Hotel',
			'The Mines'
		},
		locations = {
			'Elevator',
			'The Courtyard',
			'The Library',
			'The Reception',
			'The Grand Hallway',
			'The Hotel',
			'The Greenhouse',
			'The Infirmary',
			'Jeff Shop',
			'The Mines',
			'The Basements',
			'The Nest',
			'The Sewers',
			'The Shafts',
			'The Caverns',
			'The Adit',
			'The Dining Hall',
			'The Railway Station',
			'The Sewage Pipes',
			'The Bridges',
			'The Ruins'
		},
		visions = {
			'Trick or Treat',
			'BATTLE Mode',
			'Rush Mode',
			'The Candy Vault',
			'Super Hard Mode',
			'Endless Mode',
			'Daily Runs',
			'Chaos Mode'
		},
	},
	['Weavelings'] = {
		visions = {
			'The Candy Vault'
		},
	},
	['Weirdcore Eye'] = {
		visions = {
			'Super Hard Mode'
		},
	},
	['Weirdcore Void'] = {
		visions = {
			'Super Hard Mode'
		},
	},
	['Weirdo'] = {
		floors = {
			'The Hotel',
			'The Mines'
		},
		locations = {
			'The Courtyard',
			'The Library',
			'The Grand Hallway',
			'The Hotel',
			'The Greenhouse',
			'The Infirmary',
			'Jeff Shop',
			'The Mines',
			'The Basements',
			'The Nest',
			'The Sewers',
			'The Shafts',
			'The Caverns',
			'The Dining Hall',
			'The Railway Station',
			'The Sewage Pipes',
			'The Bridges',
			'The Ruins'
		},
		visions = {
			'Hotel-'
		},
	},
	['Witch Grampy'] = {
		visions = {
			{'Trick or Treat',
				 tooltip = 'As reskin of [[Grampy]]' }
		},
	},
	-- Hazards
	['Fallen Chandeliers'] = {
		floors = {
			'The Hotel'
		},
		visions = {
			'Hotel-',
			'Rush Mode',
			'Super Hard Mode',
			'Chaos Mode'
		},
	},
	['Firedamp'] = {
		floors = {
			'The Mines'
		},
	},
	['Water'] = {
		floors = {
			'The Mines',
			'The Outdoors',
			{'The Archives',
				 tooltip = 'In [[Z-50]]' },
			{'The Stairwell',
				 tooltip = 'Decorative in a room' }
		},
		visions = {
			'BATTLE Mode',
			'Daily Runs',
			'Trick or Treat',
			'The Candy Vault'
		},
	},
	['Cave-ins'] = {
		floors = {
			'The Mines'
		},
	},
	['Stalagmite Pits'] = {
		floors = {
			'The Mines'
		},
	},
	['Gloombat Eggs'] = {
		floors = {
			'The Mines'
		},
	},
	['Minecart'] = {
		floors = {
			'The Mines'
		},
	},
	['Duck Boards'] = {
		floors = {
			'The Mines'
		},
	},
	['The Vacuum'] = {
		floors = {
			'The Backdoor',
			'The Hotel',
			'The Mines',
			'The Archives',
			'The Outdoors',
			'The Stairwell'
		},
		visions = {
			'BATTLE Mode',
			'Rush Mode',
			'Trick or Treat',
			'Chaos Mode',
			'Daily Runs'
		},
	},
	['Currents'] = {
		floors = {
			'The Archives',
		},
	},
	['Fire Sprinklers'] = {
		floors = {
			'The Stairwell'
		},
		visions = {
			'The Candy Vault'
		},
	},
	['Crushers'] = {
		floors = {
			'The Stairwell'
		},
		visions = {
			'The Candy Vault'
		},
	},
	['Office Chair'] = {
		floors = {
			'The Archives',
			'The Stairwell'
		},
		visions = {
			'The Candy Vault'
		},
	},
	['Shopping Cart'] = {
		floors = {
			'The Stairwell'
		},
		visions = {
			'The Candy Vault'
		},
	},
	['Television Set'] = {
		floors = {
			'The Stairwell'
		},
		visions = {
			'The Candy Vault'
		},
	},
	['Evil Key'] = {
		visions = {
			'Super Hard Mode'
		},
	},
	['Banana Peel'] = {
		visions = {
			'Super Hard Mode'
		},
	},
	['Lava'] = {
		visions = {
			'Retro Mode'
		},
	},
}

local locations = { -- optional curated overrides for location cards; used before bucket:Location
	-- ['Location Name'] = { title = 'Display Name', image = 'File:Example.png' },
	['The Shafts'] = { title = 'The Generator Cave', image = '' }

}

local visions = { -- optional curated overrides for vision icons; used before bucket:Vision
	-- ['Vision Name'] = { image = 'File:Example.png' },

}


local visionNames = { -- canonical vision names (order controls Visions tab)
	'BATTLE Mode',
	'Cringle\'s Workshop',
	'Endless Mode',
	'Hotel-',
	'Retro Mode',
	'Rush Mode',
	'Super Hard Mode',
	'The Candy Vault',
	'The Rooms',
	'Trick or Treat',
	'Chaos Mode',
	'Daily Runs'
}
local floors = { -- canonical floor names (order controls Floors tab)
	'The Hotel',
	'The Mines',
	-- 'Floor 3',
	'The Backdoor',
	'The Archives',
	'The Outdoors',
	'The Stairwell'
}

return { entities = entities, locations = locations, visions = visions, floors = floors, visionNames = visionNames }