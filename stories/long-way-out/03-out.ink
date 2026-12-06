=== plane_day ===
# chapter: 4 ; Out
# scene: yukon_lake_morning
# mood: cold
# music: wind
~ day = 3
~ chill(1)
{walk_decision.travois: You're four kilometres up the valley, stopped for the night in a hollow, when the morning comes.}
The third morning. Clear and hard and blue, the kind of cold that makes the inside of your nose crackle.
Around eleven, Ines grabs your arm. "Listen."
An engine. High and far and droning, from the south. A plane — the deep note of a Twin Otter, the search-and-rescue workhorse of the North. Someone is looking. Someone is looking here.
It's coming up the valley. In a minute, maybe less, it will be overhead. Then it will be gone.
{signal_fire and not walk_decision.travois: -> plane_signal}
{flares > 0: -> plane_flare_only}
-> plane_nothing

= plane_signal
* [Light the three signal fires on the lake] -> plane_light
* {flares > 0} [Light the fires AND fire a flare] -> plane_both

= plane_light
~ lift(2)
You and Ines run out onto the ice with burning brands. The first pile catches. The second. The third is wet and won't — you're on your knees blowing into it, and the plane is overhead, and then the third pile goes up with a whoosh of white smoke, and there they are: three columns rising off the lake, a triangle anyone would know.
The plane drones over. Keeps going. Your heart stops.
Then it banks. A long, slow, beautiful turn, and it comes back, lower, and waggles its wings.
-> ending_rescue

= plane_both
~ flares -= 1
# sfx: gunshot
The fires go up, and the flare goes up, red and blazing against the blue, and the Twin Otter banks so hard you can see the pilot's face in the window.
# achievement: belt_and_braces ; Belt and Braces ; Fires and a flare. Nobody could miss that.
-> ending_rescue

= plane_flare_only
* [Fire a flare] -> plane_flare
* [Save it — they'll never see it in daylight] -> plane_nothing

= plane_flare
~ flares -= 1
# sfx: gunshot
The flare climbs, red and fizzing, and bursts high over the trees. In bright winter daylight it looks pitifully small.
{hope >= 6: The plane keeps going. Then — it banks. Someone in the right-hand seat had been looking exactly the right way at exactly the right second.}
{hope >= 6: -> ending_rescue}
The plane drones on north and doesn't turn. You stand there with the empty flare gun and watch it go until it's a dot, and then nothing.
~ lift(-3)
-> after_plane

= plane_nothing
~ lift(-3)
You run out into the open and wave your arms and scream until your throat is raw. Ines takes off her red sweater and waves it. The plane drones over, two thousand feet up, and doesn't turn, and goes on north, and the sound fades and fades.
Ray, when you get back to him, has heard everything. He doesn't say anything. There's nothing to say.
-> after_plane

=== after_plane ===
# scene: yukon_camp_night
# mood: dark
# music: night
~ food = MAX(food - 1, 0)
~ chill(2)
~ day = 4
They won't come back this way. Search grids don't double back for days.
That night Ray's leg is worse: red lines climbing up past the knee. Infection. {firstaid: You've used the last of the antibiotics from your kit.} You know what red lines mean. You give him three days. Maybe four.
Food: {food <= 1: almost nothing.} {food > 1: a little.} Hope: you can see it in Ines's face. She's stopped reading the dragon book.
{morning.plan_ines and knows_cabin and not cabin_crossing: Ines, in the dark: "Joe's cabin. Across the lake. We should have gone."}
-> vitals -> last_choice

= last_choice
* [Walk out now. Today. Toward the road.] -> walk_out
* {knows_cabin and not cabin_crossing} [Cross the lake to the cabin, whatever the ice is like] -> cabin_crossing
* [Stay. Keep the fire going. Someone will come.] -> stay_put

= stay_put
~ chill(3)
~ day = 6
You stay. You keep the fire going, and you boil spruce needles for tea, and you tell each other stories, and you wait.
{warmth <= 3: -> ending_frozen}
On the sixth day, it snows again, and the fire goes out in the night, and in the morning Ray doesn't wake up.
~ ray_alive = false
You and Ines bury him under spruce boughs and stones above the lake. Then there's nothing to do but walk.
-> walk_out

=== walk_out ===
# scene: yukon_ridge_walk
# mood: snow
# music: wind
~ heading = 315
{map: You orient Ray's topo map with the sun and pick a line north-west, along the lakes, toward the dark thread you saw from the ridge.}
{not map: You have no map. You have the sun, and the memory of a dark line on the horizon, and the old rule: follow water downhill and you'll find people.}
Walking in the North in October is not walking. It's wading: through snow to the knee, through willow thickets that grab at you like hands, over deadfall, around muskeg that doesn't freeze even when everything else has. You fall. You get up. You fall.
{not walk_decision.travois:
    ~ chill(2)
}
{walk_out > 1: You've been here before. Or everywhere looks like here.}
* [Follow the creek downhill — water leads to people] -> walk_creek
* [Climb to the ridge and keep the high ground] -> walk_ridge
* [Cut straight through the forest on the compass line] -> walk_straight

= walk_creek
~ chill(1)
~ food = MAX(food - 1, 0)
~ heading = 330
The creek winds and doubles back on itself like a lazy snake, and it adds kilometres, but it's easier going along the gravel bars, and there's open water to drink where the current is fast.
On the second afternoon you round a bend and there's a bridge. A logging bridge, timbers and steel. A road. A real road with tyre tracks frozen into the mud.
-> walk_road

= walk_ridge
~ chill(2)
~ heading = 300
The ridge is windswept, the snow blown thin, so the walking's easier. But the wind cuts through everything. By the end of the first day you can't feel your feet.
Then the cloud comes down. Whiteout. You can't see the snow in front of your boots. You can't tell up from down.
{map and warmth >= 4: You sit down in the lee of a rock, put the map on your knee and the compass on the map, and you wait, and you walk only when you can see thirty metres. It takes a day longer. You make it off the ridge.}
{map and warmth >= 4: -> walk_road}
-> ending_frozen

= walk_straight
~ hurt(2)
~ heading = 315
Straight is fastest on paper. In the forest, straight means through everything: deadfall, muskeg, a ravine you have to climb down and up on hands and knees.
On the third day you cross a frozen pond that's in the way. It's small. The ice is white. You're too tired to walk around.
{bear_seen: Halfway across, you see tracks in the snow on the far bank: huge, five-toed, fresh. You stop. The ice under you makes a soft, sad sound.}
-> vitals -> thin_ice_small

= thin_ice_small
{warmth >= 5 and health >= 4: You go through to the waist, and claw your way out on your elbows, and get a fire going with numb fingers by sheer stubbornness, and dry out, and live. You walk on.}
{warmth >= 5 and health >= 4: -> walk_road}
-> thin_ice

= walk_road
# scene: yukon_logging_road
# mood: snow
# music: wind
~ heading = 0
The road is empty in both directions. Frozen ruts. Snow-laden spruce. A sign, peppered with old bullet holes: KM 62.
{went_alone and (ines_trust <= 2 or food <= 1): -> ending_alone}
You walk. Hours. Then — headlights. A logging truck, enormous, chains on the tyres, its driver a woman in a fur hat who brakes so hard the trailer slews, and leans out, and stares at you like you're a ghost.
"Lord," she says. "Lord. You're the plane people."
-> ending_long_walk

=== ending_rescue ===
# scene: yukon_lake_morning
# mood: day
# music: silence
The Twin Otter lands on skis on the frozen lake an hour later, after circling twice to check the ice. Two search-and-rescue techs jump down and come running across the snow toward you, and one of them is laughing, and one of them is crying, and you realise only when they reach you that you're doing both.
{ray_alive: Ray goes out first, on a stretcher, swearing happily at everyone. In the plane, he grabs your sleeve. "Told you," he says. "Didn't I tell you? Nobody gets left." You don't remind him that you were the one who said it.}
Ines sits by the window all the way back to Whitehorse with her forehead against the glass, watching the land go by underneath — all those lakes and ridges and black spruce, the country her family has lived in for a thousand years — and she doesn't look frightened of it at all.
She sends you a photograph six months later: a trapline cabin in summer, her uncle Joe on the step, and a lake trout as long as her forearm.
# ending: rescue ; Three Columns of Smoke ; good
{health >= 7 and warmth >= 6: -> unscathed ->}
-> END

= unscathed
# achievement: northern_born ; Born for This ; Came out of the bush in better shape than you went in.
->->

=== ending_long_walk ===
# scene: yukon_logging_road
# mood: day
# music: silence
The truck driver's name is Darlene and she has a thermos of coffee so sweet it makes your teeth ache, and she radios the RCMP in Mayo from her cab while you sit shaking in the heat.
{walk_decision.leave_ray or (not walk_decision.travois and not after_plane.stay_put and ray_alive): The helicopter finds Ray the next morning, exactly where you left him, sitting by a fire that's down to coals, with a lake trout skeleton beside him and the flare gun in his lap. He's delirious and furious and alive. "Took your time," he tells the paramedic who reaches him first.}
{walk_decision.travois and ray_alive: Ray rode out of the bush on a stretcher made of spruce poles that you dragged for three days. The surgeon in Whitehorse says the leg will never be right. Ray says he never liked it much anyway.}
{not ray_alive: You tell them where Ray is. They bring him home in the spring, when the ground thaws. His son comes to the funeral. You tell him what Ray said, about saying hi. The son stands at the graveside for a long time after everyone else has gone.}
{ines_trust >= 4: Ines walked every step with you. On the second day she started teaching you the names of things in her language — the creek, the spruce, the raven that followed you for a whole afternoon. You've forgotten most of them. You remember the raven.}
# ending: long_walk ; The Long Way Out ; good
-> END

=== ending_trapline ===
# scene: trapline_cabin_exterior
# mood: day
# music: wind
# sfx: engine
The man on the snowmobile is in his sixties, with a face like a walnut and a beaver-fur hat, and when he sees Ines in the cabin doorway he takes off the hat and holds it against his chest.
"Ines," he says. "Ines. They said the plane went down. They said — " and then he can't say anything at all.
Joe Tetlichi has run this trapline for forty years. He has a satellite phone in a waterproof box on his sled, which he hates, and which his sister made him promise to carry. He calls it in. The helicopter comes for Ray that afternoon.
But you and Ines stay one more night, at Joe's insistence, in the warm cabin, eating moose stew, while he tells stories about her grandfather that make her laugh and cry at the same time. In the morning he drives you both out along the trapline, through country so beautiful it hurts to look at, on a sled behind the snowmobile.
"You did good," Joe tells you, at the road. "You listened to her. Most people don't listen to the kids." # achievement: listened ; You Listened ; Trusted Ines to know the land.
# ending: trapline ; Joe's Line ; secret
-> END

=== ending_frozen ===
# scene: yukon_ridge_walk
# mood: snow
# music: wind
Cold doesn't hurt, at the end. That's the thing nobody tells you. At the end, it's warm.
You sit down in the snow to rest, just for a minute. The wind has stopped, or you've stopped hearing it. You think about taking off your jacket because you're so warm, and some distant, trained part of your brain says paradoxical undressing, terminal sign, and you laugh, because it's funny, the way you're thinking in textbook words at a time like this.
{ines_trust >= 4: Ines is sitting next to you. She's holding your hand. She's saying your name over and over, very far away.}
The snow keeps falling, slow and fat and in no hurry at all.
They find the crash site in May.
# ending: frozen ; The Warm Sleep ; bad
-> END

=== thin_ice ===
# scene: yukon_frozen_lake
# mood: cold
# music: silence
# sfx: splash
The ice opens under you like a trapdoor.
The cold is not like anything. It's a fist that closes around your chest and squeezes out every breath you have. You go under, and come up, and the edge of the hole breaks under your hands, and breaks, and breaks.
{ines_trust >= 5 and cabin_crossing and thin_ice == 1: Ines throws herself flat on the ice and shoves the end of the stretcher pole at you, and you grab it, and she hauls, screaming, and you come out onto the ice like a seal, and she drags you to shore and builds the biggest fire you've ever seen. You live. Barely. You lose two toes, and you never, ever walk on a frozen lake again.}
{ines_trust >= 5 and cabin_crossing and thin_ice == 1: -> ending_trapline}
After a minute, your hands stop working. After ten, you stop being cold.
# ending: thin_ice ; Thin Ice ; bad
-> END

=== ending_bear_or_fall ===
# scene: yukon_spruce_slope
# mood: snow
# music: wind
{bear_seen: The wounds from the bear's claws go bad on the fourth day, the way wounds do out here, where nothing is clean.}
{not bear_seen: Your body has simply run out — of heat, of food, of everything it was burning to keep you upright.}
You lie in the shelter and watch the light through the spruce boughs change from grey to gold to grey. Ines brings you snow-water and holds your head. Ray tells you dirty jokes until he runs out of them, and then he tells you about his son.
You think, near the end, that you'd like to have seen the lake trout one more time. The silver of it. The speckles.
# ending: the_wild ; The Wild Keeps Its Own ; bad
-> END
