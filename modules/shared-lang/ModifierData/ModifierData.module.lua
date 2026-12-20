return {

Challenge = {

{
	title = 'ADMIN PANEL',
	description = 'Spawn [[entities]], [[items]], and troll your friends! Cannot gain [[achievements|progression]] while enabled.',
	requirements = {
		'[[Admin Panel]] Gamepass'
	},
	exclusive = nil,
	knobs = false,
	rift = false,
	progress = false,
	group = nil
},
{
	title = 'RANDOM EVENTS',
	description = 'Enable random events! Includes [[Stream_Integration|option]] to let Twitch and/or YouTube chat choose events!',
	requirements = nil,
	exclusive = nil,
	knobs = -50,
	rift = false,
	progress = false,
	group = nil
},
{
	title = 'CUSTOM SEED',
	description = 'Makes room generation & most events [[seeds|consistent]]. Updates/patches may cause changes.',
	requirements = nil,
	exclusive = nil,
	knobs = -999,
	rift = false,
	progress = false,
	group = nil
},

},

Highlight = {

{
	title = 'Trick Or Treat',
	description = '[[Trick or Treat 2024|2024 Halloween event]]. Find and eat [[Candy]] to get random effects!',
	requirements = nil,
	exclusive = nil,
	knobs = -50,
	rift = false,
	progress = false,
	group = nil,
},

{
	title = 'Voice Acting',
	description = 'Activates the [[April Fools 2024]] voicelines.',
	requirements = nil,
	exclusive = nil,
	knobs = -20,
	rift = true,
	progress = true,
	group = nil,
},

},

Random = {

{
	title = 'Uh Oh',
	description = 'Activates a random modifier.',
	requirements = nil,
	exclusive = nil,
	knobs = 10,
	rift = true,
	progress = true,
	group = 'start',
},
{
	title = 'How Unfortunate',
	description = 'Activates 3 random modifiers.',
	requirements = nil,
	exclusive = nil,
	knobs = 30,
	rift = true,
	progress = true,
	group = 'continue',
},
{
	title = 'Chaos, Chaos',
	description = 'Activates 5 random modifiers.',
	requirements = {
		'{{obj|Not Five Stars}}'
	},
	exclusive = nil,
	knobs = 50,
	rift = true,
	progress = true,
	group = 'end',
},

},

Normal = {

{
	title = 'Electrical Work',
	description = 'Lights will never flicker or break. Includes [[entity]] warnings.',
	requirements = nil,
	exclusive = nil,
	knobs = 10,
	rift = true,
	progress = true,
	group = 'start',
},
{
	title = 'Bad Electrical Work',
	description = 'More rooms will be dark. Lights will occasionally flicker and break.',
	requirements = nil,
	exclusive = nil,
	knobs = 10,
	rift = true,
	progress = true,
	group = 'continue',
},
{
	title = 'Power Shortage',
	description = 'Most rooms will be dark, even during attacks. Lights flicker and break.',
	requirements = nil,
	exclusive = nil,
	knobs = 15,
	rift = true,
	progress = true,
	group = 'continue',
},
{
	title = 'Lights Out',
	description = 'All rooms will be completely dark. Have fun!',
	requirements = {
		'{{obj|Not Five Stars}}'
	},
	exclusive = nil,
	knobs = 25,
	rift = true,
	progress = true,
	group = 'end',
},
{
	title = 'El Goblino Was Here',
	description = 'Less [[gold]] can be found.',
	requirements = nil,
	exclusive = nil,
	knobs = 5,
	rift = true,
	progress = true,
	group = 'start',
},
{
	title = 'El Goblino\'s Payday',
	description = 'No [[gold]] can be found.',
	requirements = {
		'{{obj|Not Five Stars}}'
	},
	exclusive = nil,
	knobs = 15,
	rift = true,
	progress = true,
	group = 'end',
},
{
	title = 'More Stuff',
	description = 'More [[items]] can be found.',
	requirements = nil,
	exclusive = nil,
	knobs = -50,
	rift = false,
	progress = true,
	group = 'start',
},
{
	title = 'Less Stuff',
	description = 'Less [[items]] can be found.',
	requirements = nil,
	exclusive = nil,
	knobs = 5,
	rift = true,
	progress = true,
	group = 'continue',
},
{
	title = 'Out Of Stuff',
	description = 'Non-essential [[items]] and pickups cannot be found.',
	requirements = nil,
	exclusive = nil,
	knobs = 15,
	rift = false,
	progress = true,
	group = 'continue',
},
{
	title = 'Wear And Tear',
	description = '[[Items]] have significantly less durability and/or uses.',
	requirements = nil,
	exclusive = nil,
	knobs = 5,
	rift = true,
	progress = true,
	group = 'continue',
},
{
	title = 'Small Hands',
	description = 'You can only hold up to three non-essential [[items]].',
	requirements = nil,
	exclusive = nil,
	knobs = 5,
	rift = true,
	progress = true,
	group = 'continue',
},
{
	title = 'Baby Hands',
	description = 'You can only hold one non-essential [[items|item]].',
	requirements = nil,
	exclusive = nil,
	knobs = 10,
	rift = true,
	progress = true,
	group = 'end',
},
{
	title = 'Gone Fishing',
	description = 'Most glowing [[Moonlight#Finding_essential_minor_objects|hints]] are disabled.',
	requirements = nil,
	exclusive = nil,
	knobs = 5,
	rift = true,
	progress = true,
	group = nil,
},
{
	title = 'Soundproofing',
	description = '[[Key|Keys]], [[books]], and other similar pickups no longer emit a shimmering noise.',
	requirements = nil,
	exclusive = nil,
	knobs = 5,
	rift = true,
	progress = true,
	group = nil,
},
{
	title = 'Wet Floor',
	description = 'The floor is slippery.',
	requirements = nil,
	exclusive = nil,
	knobs = 10,
	rift = true,
	progress = true,
	group = nil,
},
{
	title = 'Bad Ventilation',
	description = 'Adds fog, significantly limiting vision.',
	requirements = nil,
	exclusive = nil,
	knobs = 10,
	rift = true,
	progress = true,
	group = nil,
},
{
	title = 'Smelt It',
	description = 'Increases chance for [[Firedamp]].',
	requirements = {
		'{{obj|Whoever Smelt It}}'
	},
	exclusive = nil,
	knobs = 5,
	rift = true,
	progress = true,
	group = 'start',
},
{
	title = 'Dealt It',
	description = 'Heavily increases chance for [[Firedamp]].',
	requirements = {
		'{{obj|See You Soon}}'
	},
	exclusive = nil,
	knobs = 15,
	rift = true,
	progress = true,
	group = 'end',
},
{
	title = 'Locked And Loaded',
	description = 'Increases chance of locked rooms. Has a chance to lock normal rooms.',
	requirements = nil,
	exclusive = 'The Hotel',
	knobs = 10,
	rift = true,
	progress = true,
	group = 'start',
},
{
	title = 'Key Key Key Key',
	description = 'Almost every room is locked.',
	requirements = {
		'{{obj|Not Five Stars}}'
	},
	exclusive = 'The Hotel',
	knobs = 15,
	rift = true,
	progress = true,
	group = 'end',
},
{
	title = 'Nowhere To Hide',
	description = '[[Hiding]] spots are no longer guaranteed for everyone.',
	requirements = nil,
	exclusive = nil,
	knobs = 10,
	rift = true,
	progress = true,
	group = nil,
},
{
	title = 'Jammin\'',
	description = 'Plays some music to soothe the nerves. All other audio is muffled.',
	requirements = {
		'{{obj|Not Five Stars}}'
	},
	exclusive = nil,
	knobs = 15,
	rift = true,
	progress = true,
	group = nil,
},

},

Player = {

{
	title = 'Tripped',
	description = 'Enter with 50% [[health]]. It can be healed back.',
	requirements = nil,
	exclusive = nil,
	knobs = 5,
	rift = true,
	progress = true,
	group = 'start',
},
{
	title = 'Tripped And Fell',
	description = 'Enter with 10% [[health]]. It can be healed back.',
	requirements = nil,
	exclusive = nil,
	knobs = 10,
	rift = true,
	progress = true,
	group = 'continue',
},
{
	title = 'Last Few Breaths',
	description = 'Enter with 50% MAX [[health]].',
	requirements = nil,
	exclusive = nil,
	knobs = 10,
	rift = true,
	progress = true,
	group = 'continue',
},
{
	title = 'Last Breath',
	description = 'All [[damage]] (except for non-fatal) results in immediate death.',
	requirements = {
		'{{obj|Not Five Stars}}'
	},
	exclusive = nil,
	knobs = 20,
	rift = true,
	progress = true,
	group = 'end',
},
{
	title = 'Didn\'t Skip Leg Day',
	description = '[[Movement Speed|Movement speed]] is faster.',
	requirements = nil,
	exclusive = nil,
	knobs = -50,
	rift = true,
	progress = true,
	group = 'start',
},
{
	title = 'Faster, Faster, Faster',
	description = '[[Movement Speed|Movement speed]] is significantly faster.',
	requirements = {
		'{{obj|Not Five Stars}}'
	},
	exclusive = nil,
	knobs = -75,
	rift = false,
	progress = false,
	group = 'continue',
},
{
	title = 'MAXIMUM OVERDRIVE',
	description = '[[Movement Speed|Movement speed]] is incredibly fast.',
	requirements = {
		'{{obj|Hotel Hell}}'
	},
	exclusive = nil,
	knobs = -125,
	rift = false,
	progress = false,
	group = 'continue',
},
{
	title = 'My Knees Are Killing Me',
	description = 'Crouching is significantly slower.',
	requirements = nil,
	exclusive = nil,
	knobs = 5,
	rift = true,
	progress = true,
	group = 'continue',
},
{
	title = 'My Legs Are Killing Me',
	description = '[[Movement Speed|Movement speed]] is significantly slower.',
	requirements = nil,
	exclusive = nil,
	knobs = 10,
	rift = true,
	progress = true,
	group = 'end',
},
{
	title = 'Injuries',
	description = 'Missing [[health]] will also reduce speed.',
	requirements = nil,
	exclusive = nil,
	knobs = 5,
	rift = true,
	progress = true,
	group = nil,
},

},

Entity = {

{
	title = 'Good Time',
	description = 'Most [[entities]] will attack less often.',
	requirements = nil,
	exclusive = nil,
	knobs = -50,
	rift = true,
	progress = true,
	group = 'start',
},
{
	title = 'Bad Time',
	description = 'Most [[entities]] will attack more often.',
	requirements = nil,
	exclusive = nil,
	knobs = 10,
	rift = true,
	progress = true,
	group = 'continue',
},
{
	title = 'Really Bad Time',
	description = 'Most [[entities]] will attack much more often.',
	requirements = {
		'{{obj|Not Five Stars}}'
	},
	exclusive = nil,
	knobs = 20,
	rift = true,
	progress = true,
	group = 'continue',
},
{
	title = 'Worst Time Ever',
	description = '[[Entities]] will unfairly attack constantly.',
	requirements = {
		'{{obj|Hotel Hell}}'
	},
	exclusive = nil,
	knobs = 25,
	rift = true,
	progress = true,
	group = 'end',
},
{
	title = 'Rush Hour',
	description = '[[Rush]] will attack more often.',
	requirements = nil,
	exclusive = nil,
	knobs = 10,
	rift = true,
	progress = true,
	group = nil,
},
{
	title = 'I\'m Runnin\' Here',
	description = '[[Rush]] will move quicker.',
	requirements = nil,
	exclusive = nil,
	knobs = 10,
	rift = true,
	progress = true,
	group = nil,
},
{
	title = 'I\'m Tip-Toein\' Here',
	description = '[[Rush]] will emit no sound.',
	requirements = {
		'{{obj|Stay Out Of My Way}}'
	},
	exclusive = nil,
	knobs = 10,
	rift = true,
	progress = true,
	group = nil,
},
{
	title = 'Rush Around',
	description = '[[Rush]] can attack from the door ahead, instead of the last door.',
	requirements = {
		'{{obj|See You Soon}}'
	},
	exclusive = 'The Hotel',
	knobs = 5,
	rift = true,
	progress = true,
	group = nil,
},
{
	title = 'Wrong Number',
	description = '[[Dupe]] will spawn more and increase in difficulty.',
	requirements = nil,
	exclusive = nil,
	knobs = 5,
	rift = true,
	progress = true,
	group = 'start',
},
{
	title = 'Battle Of Wits',
	description = '[[Dupe]] will almost always spawn and is set to maximum difficulty.',
	requirements = {
		'{{obj|Outwitted}}'
	},
	exclusive = nil,
	knobs = 15,
	rift = true,
	progress = true,
	group = 'end',
},
{
	title = 'I\'m Everywhere',
	description = '[[Screech]] can attack in any room.',
	requirements = nil,
	exclusive = 'The Hotel',
	knobs = 5,
	rift = true,
	progress = true,
	group = nil,
},
{
	title = 'Think Fast',
	description = '[[Screech]] will attack more and give less time to react.',
	requirements = nil,
	exclusive = nil,
	knobs = 5,
	rift = true,
	progress = true,
	group = 'start',
},
{
	title = 'Think Faster',
	description = '[[Screech]] will attack much more and give even less time to react.',
	requirements = {
		'{{obj|I Hate You}}'
	},
	exclusive = nil,
	knobs = 10,
	rift = true,
	progress = true,
	group = 'end',
},
{
	title = 'Bug Spray',
	description = '[[Timothy]] is nowhere to be found :(',
	requirements = nil,
	exclusive = nil,
	knobs = -10,
	rift = true,
	progress = true,
	group = 'start',
},
{
	title = 'Itchy',
	description = '[[Timothy]] will attack more often. Its bite can be fatal.',
	requirements = nil,
	exclusive = nil,
	knobs = 5,
	rift = true,
	progress = true,
	group = 'end',
},
{
	title = 'Nosey',
	description = '[[Eyes]] will spawn more.',
	requirements = nil,
	exclusive = nil,
	knobs = 5,
	rift = true,
	progress = true,
	group = 'start',
},
{
	title = 'Always Watching',
	description = '[[Eyes]] will always spawn.',
	requirements = {
		'{{obj|You Can\'t See Me}}'
	},
	exclusive = nil,
	knobs = 10,
	rift = true,
	progress = true,
	group = 'continue',
},
{
	title = 'Seeing Double',
	description = 'Two sets of [[Eyes]] will always spawn.',
	requirements = {
		'{{obj|Not Five Stars}}'
	},
	exclusive = nil,
	knobs = 15,
	rift = true,
	progress = true,
	group = 'continue',
},
{
	title = 'Four Eyes',
	description = 'Four sets of [[Eyes]] will always spawn.',
	requirements = {
		'{{obj|Hotel Hell}}'
	},
	exclusive = nil,
	knobs = 20,
	rift = true,
	progress = true,
	group = 'end',
},
{
	title = 'Every Angle',
	description = '[[Eyes]] will teleport around the room.',
	requirements = {
		'{{obj|See You Soon}}'
	},
	exclusive = 'The Hotel',
	knobs = 5,
	rift = true,
	progress = true,
	group = nil,
},
{
	title = 'Come Back Here',
	description = '[[Figure]] is faster.',
	requirements = {
		'{{obj|All Figured Out}}'
	},
	exclusive = nil,
	knobs = 5,
	rift = true,
	progress = true,
	group = nil,
},
{
	title = 'Back For Seconds',
	description = '[[Ambush]] will attack more.',
	requirements = {
		'{{obj|Unbound}}'
	},
	exclusive = nil,
	knobs = 10,
	rift = true,
	progress = true,
	group = nil,
},
{
	title = 'Afterimage',
	description = '[[Ambush]] will attack faster.',
	requirements = {
		'{{obj|Unbound}}'
	},
	exclusive = nil,
	knobs = 10,
	rift = true,
	progress = true,
	group = nil,
},
{
	title = 'Rent\'s Due',
	description = '[[Hide]] will attack as fast as possible.',
	requirements = nil,
	exclusive = nil,
	knobs = 15,
	rift = true,
	progress = true,
	group = nil,
},
{
	title = 'New Roommate',
	description = '[[Hide]] will reside in the last hiding spot you entered.',
	requirements = {
		'{{obj|See You Soon}}'
	},
	exclusive = 'The Hotel',
	knobs = 5,
	rift = true,
	progress = true,
	group = nil,
},
{
	title = 'Watch Your Step',
	description = '[[Snare]] occasionally spawns throughout the floor.',
	requirements = nil,
	exclusive = 'The Hotel',
	knobs = 5,
	rift = true,
	progress = true,
	group = 'start',
},
{
	title = 'Are Those Pancakes?!',
	description = '[[Snare]] spawns in multiples throughout the floor.',
	requirements = {
		'{{obj|Not Five Stars}}'
	},
	exclusive = 'The Hotel',
	knobs = 10,
	rift = true,
	progress = true,
	group = 'continue',
},
{
	title = 'I Love Pancakes!!!',
	description = 'There are too many [[Snare|Snares]]. Its attack can now be fatal.',
	requirements = {
		'{{obj|Hotel Hell}}'
	},
	exclusive = 'The Hotel',
	knobs = 15,
	rift = true,
	progress = true,
	group = 'end',
},
{
	title = 'Run From It',
	description = '[[Dread]] spawns in earlier.',
	requirements = {
		'{{obj|Dead Of Night}}'
	},
	exclusive = nil,
	knobs = 5,
	rift = true,
	progress = true,
	group = 'start',
},
{
	title = 'Destiny Still Arrives',
	description = '[[Dread]] spawns in much earlier.',
	requirements = {
		'{{obj|It\'s Not My Time}}'
	},
	exclusive = nil,
	knobs = 10,
	rift = true,
	progress = true,
	group = 'end',
},
{
	title = 'Haha',
	description = '[[Giggle|Giggles]] can be found (more, if in [[The Mines]]).',
	requirements = {
		'{{obj|Just A Prank}}'
	},
	exclusive = nil,
	knobs = 5,
	rift = true,
	progress = true,
	group = 'start',
},
{
	title = 'Laughing Stock',
	description = '[[Giggle|Giggles]] are everywhere.',
	requirements = {
		'{{obj|Helping Hand}}'
	},
	exclusive = nil,
	knobs = 10,
	rift = true,
	progress = true,
	group = 'continue',
},
{
	title = 'No Laughing Matter',
	description = '[[Giggle|Giggles]] are everywhere. They don\'t laugh.',
	requirements = {
		'{{obj|Not Funny}}'
	},
	exclusive = nil,
	knobs = 15,
	rift = true,
	progress = true,
	group = 'end',
},
{
	title = 'Dripped Out',
	description = '[[Giggle|Giggles]] cannot be affect by light sources anymore.',
	requirements = {
		'{{obj|Not Funny}}'
	},
	exclusive = nil,
	knobs = 5,
	rift = true,
	progress = true,
	group = nil,
},
{
	title = 'Infested',
	description = '[[Gloombat|Gloombats]] can be found (more, if in [[The Mines]]).',
	requirements = {
		'{{obj|I Don\'t Believe My Eyes}}'
	},
	exclusive = nil,
	knobs = 5,
	rift = true,
	progress = true,
	group = 'start',
},
{
	title = 'Bug Problem',
	description = '[[Gloombat|Gloombats]] spawn much more frequently.',
	requirements = {
		'{{obj|Bug Bomb}}'
	},
	exclusive = nil,
	knobs = 10,
	rift = true,
	progress = true,
	group = 'end',
},
{
	title = 'Stop Right Then',
	description = '[[A-90]] from [[The Rooms]] [[Visions|vision]] has a chance to attack.',
	requirements = {
		'{{obj|Emergency Exit}}'
	},
	exclusive = nil,
	knobs = 15,
	rift = true,
	progress = true,
	group = 'start'
},
{
	title = 'Room For More',
	description = 'All [[entities]] from [[The Rooms]] [[Visions|vision]] have a chance to attack.',
	requirements = {
		'{{obj|Emergency Exit}}'
	},
    exclusive = nil,
    knobs = 20,
    rift = true,
    progress = true,
    group = 'end'
},
{
	title = 'Blitz, Oh',
	description = '[[Blitz]] from [[The Backdoor]] has a chance to attack.',
	requirements = {
		'{{obj|Other Way Around}}'
	},
	exclusive = nil,
	knobs = 5,
	rift = true,
	progress = true,
	group = nil,
},
{
	title = 'Look, Man',
	description = 'The [[Lookman]] from [[The Backdoor]] has a chance to appear.',
	requirements = {
		'{{obj|Other Way Around}}'
	},
	exclusive = nil,
	knobs = 10,
	rift = true,
	progress = true,
	group = nil,
},
{
	title = 'Vacuum Sealed',
	description = 'Some doors will lead... nowhere (like in [[The Backdoor]]).',
	requirements = {
		'{{obj|Other Way Around}}'
	},
	exclusive = nil,
	knobs = 10,
	rift = true,
	progress = true,
	group = nil,
},
{
	title = 'Make Haste',
	description = '[[The Backdoor]]\'s timer and levers will appear. [[Haste]] attacks if the timer hits 0.',
	requirements = {
		'{{obj|Other Way Around}}'
	},
	exclusive = 'The Hotel',
	knobs = 25,
	rift = true,
	progress = true,
	group = nil,
},

},

Testing = {
	
{
	title = 'MOCK PROFILE',
	description = 'Temporarily wipe your data for testing. Does not save.',
	requirements = nil,
	exclusive = nil,
	knobs = 0,
	rift = true,
	progress = true,
	group = 'continue',
},
 
{
	title = 'UNLOCK ALL JOURNAL',
	description = 'Unlocks all journal entries EXCLUDING sub-content. See UNLOCK ALL JOURNAL+ for that! Data does not save.',
	requirements = nil,
	exclusive = nil,
	knobs = 0,
	rift = true,
	progress = true,
	group = 'continue',
},
 
{
	title = 'UNLOCK ALL JOURNAL+',
	description = 'Fully unlocks the entire journal INCLUDING sub-content. Data does not save.',
	requirements = nil,
	exclusive = nil,
	knobs = 0,
	rift = true,
	progress = true,
	group = 'continue',
},
{
	title = 'SKIP TO OUTDOORS MAZE',
	description = 'Doesn\'t count as a mod, DISABLES ALL MODS.',
	requirements = nil,
	exclusive = nil,
	knobs = 0,
	rift = true,
	progress = true,
	group = 'continue',
},
{
	title = 'MINES: SKIP TO 1ST SEEK',
	description = 'DISABLES ALL MODS. TESTING ONLY.',
	requirements = nil,
	exclusive = nil,
	knobs = 0,
	rift = true,
	progress = true,
	group = 'start',
},
{
	title = 'MINES: SKIP TO 2ND SEEK',
	description = 'DISABLES ALL MODS. TESTING ONLY.',
	requirements = nil,
	exclusive = nil,
	knobs = 0,
	rift = true,
	progress = true,
	group = 'end',
},
{
	title = 'TRAILER TESTING',
	description = 'Umm yea',
	requirements = nil,
	exclusive = nil,
	knobs = -999,
	rift = false,
	progress = false,
	group = nil,
},
 
{
	title = 'SKIP TO LIBRARY',
	description = 'Doesn\'t count as a mod, DISABLES ALL MODS.',
	requirements = nil,
	exclusive = nil,
	knobs = 0,
	rift = true,
	progress = true,
	group = 'start',
},
 
{
	title = 'SKIP TO ARCHIVES',
	description = 'Gives essential items. Doesn\'t count as a mod, DISABLES ALL MODS.',
	requirements = nil,
	exclusive = nil,
	knobs = 0,
	rift = true,
	progress = true,
	group = 'continue',
},
{
	title = 'SKIP TO END',
	description = 'Gives essential items. Doesn\'t count as a mod, DISABLES ALL MODS.',
	requirements = nil,
	exclusive = nil,
	knobs = 0,
	rift = true,
	progress = true,
	group = 'end',
},
 
},

Removed = {

{
	title = 'Lights On',
	description = 'Less rooms will be dark.',
	requirements = nil,
	exclusive = 'The Hotel',
	knobs = -25,
	rift = true,
	progress = true,
	group = nil,
	reason = 'Didn\'t affect gameplay enough to be justified (could return in future updates).'
},
{
	title = 'El Goblino On Break',
	description = 'More [[gold]] can be found.',
	requirements = nil,
	exclusive = 'The Hotel',
	knobs = -50,
	rift = true,
	progress = true,
	group = nil,
	reason = 'Allowed for absurd [[knobs|knob]] grinding despite the knob bonus reduction.'
},
{
	title = 'A Few Places To Hide',
	description = '[[Hiding]] spots are no longer guaranteed for everyone.',
	requirements = nil,
	exclusive = 'The Hotel',
	knobs = 5,
	rift = true,
	progress = true,
	group = nil,
	reason = 'Overriden to make room for the new version of {{Color|Nowhere To Hide}}.'
},
{
	title = 'Again & Again & Again',
	description = '[[Ambush]] will endlessly attack.',
	requirements = {
		'{{obj|Hotel Hell}}'
	},
	exclusive = 'The Hotel',
	knobs = 25,
	rift = true,
	progress = true,
	group = nil,
	reason = 'The modifier broke ever since [[Ambush]] was reworked in [[The Mines Update]] and would continue to break every time it was fixed.'
},	
{
	title = 'You Really Can Run',
	description = '[[Seek]]\'s chase will be longer and start earlier.',
	requirements = {
		'{{obj|Take A Breather}}'
	},
	exclusive = 'The Hotel',
	knobs = 5,
	rift = true,
	progress = true,
	group = nil,
	reason = 'Made the game easier since a longer [[Seek]] chase would mean more rooms skipped.'
},	
{
	title = 'It Can Run Too',
	description = '[[Seek]] runs unfairly faster.',
	requirements = nil,
	exclusive = nil,
	knobs = 5,
	rift = true,
	progress = true,
	group = nil,
	reason = '[[Seek]]\'s movement speed was reworked in [[The Mines Update]] to be dynamic instead of a fixed number, breaking the modifier and causing it to do nothing.'
},
{
	title = 'Roundabout',
	description = '[[Halt]] is guaranteed to attack, and is significantly more difficult.',
	requirements = {
		'{{obj|Two Steps Ahead}}'
	},
	exclusive = 'The Hotel',
	knobs = 10,
	rift = true,
	progress = true,
	group = nil,
	reason = '[[Halt]]\'s movement was reworked in [[The Mines Update]] to directly follow the player, which would have caused the modifier to work incorrectly.'
},

},

Upcoming = {

{
	title = 'Upcoming Modifier 1',
	description = 'Adds a hunger bar, where you have to eat to survive.',
	requirements = nil,
	exclusive = nil,
	knobs = nil,
	rift = true,
	progress = true,
},
{
	title = 'Upcoming Modifier 2',
	description = 'The [[Forget-Me-Nots]] room is randomized every time',
	requirements = nil,
	exclusive = nil,
	knobs = nil,
	rift = true,
	progress = true,
},
{ 
	title = 'Upcoming Modifier 3',
	description = '[[Monuments]] have a chance to mimic most furniture',
	requirements = nil,
	exclusive = nil,
	knobs = nil,
	rift = true,
	progress = true,
},

},

Scrapped = {

{
	title = 'Pocket Change',
	description = 'Enter with 100 gold.',
	requirements = nil,
	exclusive = nil,
	knobs = nil,
	rift = true,
	progress = true,
},
{
	title = 'One For All',
	description = 'All items can be picked up by everyone.',
	requirements = nil,
	exclusive = nil,
	knobs = nil,
	rift = true,
	progress = true,
},

},

}