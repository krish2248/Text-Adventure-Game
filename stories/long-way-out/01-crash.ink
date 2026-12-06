# title: The Long Way Out
# genre: Survival
# skin: survival
# blurb: A bush plane goes down in the Yukon in October. You're a paramedic with a broken pilot, a frightened teenager, one flare and a sky that's going to snow. Help is ninety miles away, in a direction you can't see.
# palette: #1b2530,#c9733a,#ffb347
# hud: health:Health:10, warmth:Warmth:10, food:Supplies:10, hope:Hope:10
# items: flare:Flare gun, axe:Hatchet, firstaid:First-aid kit, map:Map, line:Fishing line, lighter:Lighter, snares:Snare wire, rifle:Rifle

VAR health = 8
VAR warmth = 7
VAR food = 4
VAR hope = 5
VAR heading = 0
VAR day = 1
VAR flare = false
VAR axe = false
VAR firstaid = false
VAR map = false
VAR line = false
VAR lighter = true
VAR snares = false
VAR rifle = false
VAR ray_splinted = false
VAR ray_alive = true
VAR ines_trust = 3
VAR signal_fire = false
VAR shelter = 0
VAR flares = 0
VAR knows_cabin = false
VAR bear_seen = false
VAR went_alone = false
VAR moose = false

-> crash

=== function hurt(n) ===
~ health = MAX(MIN(health - n, 10), 0)

=== function chill(n) ===
~ warmth = MAX(MIN(warmth - n, 10), 0)

=== function eat(n) ===
~ food = MAX(MIN(food + n, 10), 0)

=== function lift(n) ===
~ hope = MAX(MIN(hope + n, 10), 0)

=== vitals ===
{health <= 0: -> ending_bear_or_fall}
{warmth <= 0: -> ending_frozen}
->->

=== crash ===
# chapter: 1 ; The Crash
# scene: yukon_crash_site
# mood: cold
# music: wind
# sfx: engine
The last thing you remember clearly is the stall horn, a flat electronic bleat that the pilot slapped at like a fly. Then trees, very close and very fast, and a sound like the world being torn along a perforated line.
Now there is silence, and cold, and the smell of aviation fuel and crushed spruce.
You're hanging sideways in your seatbelt. The de Havilland Beaver is on its side in a stand of black spruce on a slope above a frozen lake, its right wing folded back like a broken bird's. Through the cracked windscreen the sky is the colour of dirty dishwater, and the first flakes of snow are drifting down, slow and fat and in no hurry at all.
Your name is printed on the jacket you're wearing: WHITEHORSE GENERAL — PARAMEDIC. You were flying out to a mining camp to bring back a man with a crushed hand.
In the seat in front of you, the pilot — Ray, sixty, who told dirty jokes all the way from Whitehorse — is groaning. Behind you, the other passenger, a sixteen-year-old girl named Ines going home to her family at the camp, is screaming, one long continuous note.
Fuel is dripping somewhere. The drip is getting faster.
* [Get Ines out first — she's screaming, so she's breathing] -> crash_ines
* [Check Ray — the pilot's the one who knows where you are] -> crash_ray
* [Grab every bag you can reach before you move anyone] -> crash_bags

= crash_ines
~ ines_trust += 2
You unclip, fall, swear, and climb back through the cabin to her. She's pinned by a duffel bag and her own panic, not by metal. You get your hands on either side of her face and make her look at you.
"Hey. Hey. I'm a paramedic. I've got you. What's your name?"
"Ines." Her teeth are chattering. "Ines Tetlichi. Are we going to die?"
"Not today. Today we're getting out of a plane. One thing at a time."
You get her out through the jammed door with your shoulder and into the snow. She stands there shaking, then turns and looks back at the plane, and you see her decide to be brave. It's an extraordinary thing to watch.
"Ray," she says. "Ray's still in there."
-> crash_ray

= crash_ray
Ray's leg is wrong below the knee — the angle a leg shouldn't have — and there's blood soaking his jeans, but it's dark and slow, not bright and pumping. Not arterial. His face is grey. He's awake.
"Well," he says, through his teeth. "That's not how I usually land her."
"Where are we, Ray?"
"Hundred and some clicks north of Mayo. Off the flight plan." He coughs. "I went round a weather cell. Didn't file the change. Stupid. Stupid old man." He grips your wrist. "Emergency locator's busted, I saw the light go. Nobody's looking here. You hear me? Nobody's looking here."
Fuel drips steadily onto the warm engine block. Each drop hisses.
* [Drag him out now, broken leg and all] -> crash_drag
* [Splint the leg first, inside the plane] -> crash_splint

= crash_drag
~ hurt(1)
~ lift(-1)
He screams when you move him, a sound you'll hear later in the night. You get him out and twenty metres up the slope into the trees, and you're both lying in the snow panting when the engine finally catches.
It isn't a big explosion. It's a soft whump, and then the cabin is full of yellow light, and then the plane is burning, quietly and thoroughly, with everything you didn't take out of it.
Ray watches it burn with his jaw tight. "There goes the survival kit," he says.
-> camp_start

= crash_splint
~ ray_splinted = true
~ hurt(1)
~ lift(1)
You work fast — a broken seat strut, your belt, his belt, a roll of duct tape from the door pocket. He bites down on his glove. It isn't pretty, but when you're done the leg's straight and still.
"Now," you say, and you and Ines drag him out between you, and you're thirty metres away when the engine catches with a soft whump and the cabin fills with yellow light.
You saved the leg. You didn't save anything else.
-> camp_start

= crash_bags
~ flare = true
~ flares = 2
~ firstaid = true
~ axe = true
~ map = true
~ ines_trust -= 1
You work by feel in the tilted cabin, ignoring the screaming, ignoring Ray. Survival kit from under the pilot's seat: flare gun, two flares, a hatchet. Your own first-aid bag. Ray's chart bag with a topo map. Every second you spend, the fuel drips faster.
Then you get them out — Ines first, then Ray, his leg dragging, him yelling at you the whole way.
You're thirty metres up the slope when the engine catches. Whump. The plane burns.
Ines looks at the bags in your arms, and then at you, and doesn't say anything. She doesn't have to.
"Smart," Ray grunts. "Cold. But smart." He glances at the flare gun. "You're going to need that."
{not ray_splinted: You splint his leg in the snow, by the light of the burning plane, while Ines holds the flashlight and won't look at you.}
~ ray_splinted = true
-> camp_start

=== camp_start ===
# scene: yukon_spruce_slope
# mood: snow
# music: wind
The plane burns down to a black skeleton. The snow keeps falling. It's three in the afternoon and already the light is going — in October, this far north, you have maybe two hours.
You take stock. Three people. {ray_splinted: One with a splinted leg.} {not ray_splinted: One with a broken leg you haven't set yet.} {firstaid: A first-aid kit.} {flare: A flare gun with two flares.} {axe: A hatchet.} {map: A topo map.} A lighter in your pocket. Ines has a backpack: a sweater, a bag of trail mix, two granola bars, a phone with no signal, and a paperback with a dragon on the cover.
The rule of threes, from the course you took a lifetime ago: three minutes without air, three hours without shelter, three days without water, three weeks without food. Shelter is the clock that's ticking.
{not ray_splinted: -> splint_now}
-> first_night

= splint_now
~ ray_splinted = true
~ hurt(1)
You set Ray's leg in the snow with Ines holding his shoulders. He passes out halfway, which is a mercy for everybody. When he comes to, the leg's splinted with spruce poles and the sleeves of your spare shirt.
"Thanks, doc," he mumbles. "Remind me to give you a bad review."
-> first_night

=== first_night ===
# chapter: 2 ; The First Night
# scene: yukon_forest_dusk
# mood: snow
# music: wind
~ heading = 40
Two hours of light. Maybe less. You can't do everything. You have to choose what keeps you alive until morning.
-> night_tasks

= night_tasks
{night_tasks > 2: The last of the light goes. Whatever you have now, it's what you've got.}
{night_tasks > 2: -> first_dark}
* [Build a proper lean-to with spruce boughs] -> task_shelter
* [Gather enough dry wood for a fire that lasts all night] -> task_fire
* [Go back to the wreck and salvage what didn't burn] -> task_wreck
* [Climb the ridge for a look before dark] -> task_ridge

= task_shelter
~ shelter += 2
~ chill(-1)
{axe: The hatchet makes it fast.} {not axe: Without an axe you break branches by hand and by boot, and your palms are bleeding by the end.} You lean long poles against a fallen spruce, thatch them thick with boughs, and pile more boughs on the ground inside a foot deep, because the ground will steal your heat faster than the air will.
Ines works next to you without being asked. She knows how to do this. "My grandpa," she says. "He made me do it every summer. I thought it was boring."
"Is it boring now?"
"It's the best thing anyone ever made me do," she says.
~ ines_trust += 1
-> night_tasks

= task_fire
~ chill(-2)
~ lift(1)
Dead spruce, standing — the lower branches, dry and grey, the ones the old guides call squaw wood. Birch bark from a deadfall: it burns even wet, curling like paper money. You build a fire against a rock so the heat reflects back at the shelter, and you light it on the second try with the lighter in your cupped hands.
The first flame is the most beautiful thing you've ever seen. Ray actually laughs.
"Now we're camping," he says.
-> night_tasks

= task_wreck
~ chill(1)
{not flare: In the smouldering skeleton of the cabin, under a buckled seat, the metal survival box has survived. It's scorched and too hot to touch for a minute. Inside: a flare gun with two cartridges, a hatchet, a coil of snare wire, and a fishing kit in a tobacco tin.}
{not flare:
    ~ flare = true
    ~ flares = 2
    ~ axe = true
}
{flare: The wreck is mostly ash now. But in what's left of the tail section, where the fire didn't reach, there's a coil of snare wire and a tobacco tin with fishing line and hooks.}
~ snares = true
~ line = true
{not map: And jammed against the tail bulkhead, singed at one corner, Ray's chart bag. The topo map inside is still readable.}
~ map = true
-> night_tasks

= task_ridge
~ chill(1)
~ hurt(1)
~ heading = 310
The ridge above the slope is steeper than it looks, and the snow hides the gaps between the rocks. You turn your ankle once, not badly. At the top you stand in the wind and look.
The valley below is a long white trough with a frozen lake at the bottom and black spruce on every side. To the north-west, very faint, at the edge of sight, a thread of something dark across the white — a cut line, maybe, or a road, or a river. Thirty, forty kilometres. To the east, closer, on the far side of the lake, a single straight line on a hillside that nature doesn't make: the roof of a cabin, or what's left of one.
~ knows_cabin = true
You get back to camp in the blue dark, cold to the bone, with your head full of a map nobody drew.
-> vitals -> night_tasks

=== first_dark ===
# scene: yukon_camp_night
# mood: dark
# music: night
{shelter < 2:
    ~ chill(3)
}
{not first_night.task_fire:
    ~ chill(2)
}
The dark this far north is a physical thing. It comes down like a lid.
{first_night.task_fire: The fire holds it back, a small orange room in an enormous black house.}
{not first_night.task_fire: Without a fire, the dark comes right up to you and sits there. You huddle together, all three of you, in a pile of bodies and coats, and nobody sleeps.}
{shelter < 2: The wind finds every gap in your clothes, and some gaps you didn't know you had.}
Around midnight, Ray starts to talk, the way people talk when the dark makes them honest. About his ex-wife in Dawson. About the son he hasn't spoken to in six years. About the weather cell he went round instead of through, and the flight plan he didn't change, and how nobody is going to look for you here because of him.
"If I can't walk out," he says, "you leave me. You hear? You take the kid and you walk. Don't be a hero."
* ["Nobody's getting left."] -> dark_promise
* ["Let's talk about that in the morning."] -> dark_later
* ["If it comes to it, I will."] -> dark_honest

= dark_promise
~ lift(2)
~ ines_trust += 1
Ray snorts. But you see his shoulders drop an inch, like he's been holding them up since the stall horn.
Ines, curled against your back, says quietly, "Nobody's getting left," as if she's signing something.
-> vitals -> morning

= dark_later
~ lift(1)
"Morning," Ray agrees, and closes his eyes. "Everything's better in the morning. Except my leg."
-> vitals -> morning

= dark_honest
~ lift(-1)
~ ines_trust -= 1
Ray nods slowly. "Good," he says. "Good. That's the right answer."
Ines doesn't say anything. But later, when you think she's asleep, you feel her move a little further away from you.
-> vitals -> morning
