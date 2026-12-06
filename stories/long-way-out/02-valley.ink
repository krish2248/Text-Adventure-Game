=== morning ===
# chapter: 3 ; The Valley
# scene: yukon_lake_morning
# mood: cold
# music: wind
~ day = 2
~ food = MAX(food - 1, 0)
~ heading = 90
Morning comes up pink and enormous over the lake. The snow has stopped. The world is so quiet you can hear the ice on the lake ticking as the sun touches it.
You're alive. All three of you. You didn't know until now how much you doubted that.
Ray's leg is swollen and hot to the touch; his face is the colour of putty. {firstaid: You give him two of the codeine from your kit and clean the wound properly.} {not firstaid: You have nothing for the pain but snow and talk.} Ines has already relit the fire from the coals, without being asked, and is melting snow in the trail-mix bag.
"So," Ray says. "Doc. What's the plan?"
-> day_plan

= day_plan
{day >= 3: -> plane_day}
Today you can do two things well, or three things badly.
* [Build three signal fires on the lake ice in a triangle — the international distress signal] -> plan_signal
* {line} [Fish through the ice] -> plan_fish
* {snares} [Set snares along the rabbit runs] -> plan_snares
* {knows_cabin} [Cross the lake to the cabin you saw from the ridge] -> cabin_crossing
* [Talk to Ines about the land — she grew up up here] -> plan_ines
* [Follow the creek up to the old hunting stand Ray mentioned] -> hunting_stand
+ {day_plan > 1} [Start walking out to the north-west, today] -> walk_decision
+ {day_plan > 2} [That's enough for today. Back to camp.] -> second_night

= plan_signal
~ signal_fire = true
~ chill(1)
~ lift(1)
You and Ines drag deadfall out onto the lake, fifty paces between each pile, until there are three of them, a triangle you could see from the sky. You stuff the bases with birch bark and spruce boughs that will smoke white when they catch, and you leave them unlit, ready. When you hear an engine, you'll have maybe a minute to light all three.
"Will they see it?" Ines asks.
"If they come," you say. You don't say: if.
-> vitals -> day_plan

= plan_fish
~ eat(3)
~ chill(1)
{axe: You chop a hole through the ice with the hatchet — it's only four inches thick near the shore, which is a fact you file away carefully.} {not axe: You break through the thin ice near the shore with a rock, which tells you something important about how thin the ice is.}
The fishing line goes down into black water. For an hour, nothing. Then Ines's line goes tight, and she hauls up a lake trout as long as her forearm, silver and speckled and furious, and she sits down in the snow and laughs until she cries.
You eat it cooked on a stick over the fire, all three of you, with your fingers. It's the best meal any of you has ever had.
-> vitals -> day_plan

= plan_snares
~ eat(2)
Rabbit runs are everywhere once you know how to look: narrow trails tramped into the snow under the spruce, little highways. You set six snares from the wire. By evening, two have caught. Ines shows you how her grandpa cleaned them, quick and neat and without any sentiment at all.
-> day_plan

= plan_ines
~ ines_trust += 2
~ lift(1)
You sit next to her by the fire. She's reading the dragon paperback, or pretending to.
"You grew up near the camp?"
"Near Mayo. My family's from up here. Way back." She closes the book on her finger. "My grandpa had a trapline. We'd go out at freeze-up every year, him and my uncle Joe and me, check the cabins, set the lines." She looks across the lake. "There were cabins all over this country once. Every family had a line."
{knows_cabin: You tell her about the roof you saw from the ridge, on the far side of the lake. She goes very still. "What did it look like?" she asks. When you describe it — the slope, the straight line of the roof, the single dead pine beside it like a flagpole — she stands up. "That's Joe's cabin," she says. "That's my uncle's line. He'll be checking it before the lake freezes hard. That's this week."}
{knows_cabin: -> family_line ->}
-> day_plan

= family_line
# achievement: family_line ; Family Line ; Learned whose cabin it was.
->->

=== cabin_crossing ===
# scene: yukon_frozen_lake
# mood: cold
# music: wind
~ heading = 100
The lake is a kilometre across. The cabin is on the far side. Going round by the shore is three times the distance through deadfall and willow thickets, with Ray on a stretcher made of spruce poles.
{morning.plan_fish: You remember the ice by the shore: four inches. Maybe less further out.}
The ice looks solid. It's white and dry and the snow on it squeaks. But there are dark patches out toward the middle, like bruises.
* [Go straight across the ice — it's faster, and Ray won't last the long way] -> ice_straight
* [Go the long way around the shore] -> ice_shore
* [Go alone across the ice first, to test it] -> ice_alone

= ice_straight
{morning.plan_fish or morning.plan_ines: -> ice_careful}
~ chill(3)
# sfx: glass
Halfway across, the ice makes a sound like a rifle shot, and a crack runs out from under your boot in both directions, fast as lightning on a stormy sky.
-> thin_ice

= ice_careful
You know the ice is thin by the shore and thinner over the dark patches. You keep to the white, you spread out, and you drag Ray on the stretcher on a long rope behind you so your weight is never in one place. Twice the ice groans. Twice you freeze and wait and breathe.
You make it across.
-> trapline_cabin

= ice_shore
~ chill(2)
~ hurt(1)
~ food = MAX(food - 1, 0)
It takes all day. Willow thickets that grab the stretcher, deadfall you have to chop through, a beaver dam you have to cross on your knees. Ray stops talking around noon. Ines starts singing — old songs, in a language you don't know — to keep the rhythm of your steps.
At dusk, you reach the cabin.
-> vitals -> trapline_cabin

= ice_alone
~ chill(2)
You go out alone with a long pole across your body, the way you'd go out to rescue someone who's fallen through. Three hundred metres out, over a dark patch, the ice sags under you like a trampoline, and you lie flat and spread your weight and crawl back the way you came, heart going like a drum.
Now you know where it's thin. You come back for the others and lead them across along the white ridges, well away from the dark.
~ lift(1)
-> trapline_cabin

=== trapline_cabin ===
# scene: trapline_cabin_interior
# mood: calm
# music: fire
The cabin is small and old and solid: logs chinked with moss, a sod roof under the snow, a tin stove with a stovepipe going up through a hole lined with a coffee can. A bunk. A table. A shelf with tins of beans and coffee and a jar of lard. A calendar from 2019. On the door, on a nail, a pair of snowshoes.
On the table, under a stone, a sheet of paper in pencil: JOE T. LINE CABIN 3. CHECK AT FREEZE-UP. TAKE WHAT YOU NEED LEAVE WHAT YOU CAN.
{morning.plan_ines: Ines puts her hand flat on the paper and holds it there. "He's coming," she says. "He always comes."}
You light the stove. You put Ray in the bunk. The heat comes up and fills the room, and for the first time in two days, nobody is cold.
~ warmth = 10
~ eat(4)
~ lift(3)
* [Wait here for Joe] -> wait_for_joe
* [Leave Ray and Ines here and walk out for help] -> walk_alone_from_cabin

= wait_for_joe
{morning.plan_ines or ines_trust >= 5: -> ending_trapline}
Four days. Five. The beans run low. The lake freezes hard. On the sixth day you hear an engine — not a plane, a snowmobile — and a man in a beaver hat comes up from the lake towing a sled, and stops dead at the sight of smoke from his chimney.
-> ending_trapline

= walk_alone_from_cabin
-> walk_out

=== walk_decision ===
# scene: yukon_spruce_slope
# mood: cold
# music: wind
~ heading = 315
The road, if it's a road, is thirty or forty kilometres north-west, through country you've only seen from a ridge. Three days on foot for someone fit. Ray can't walk at all.
"Go," Ray says. "Both of you. Leave me the fire and the fish and go."
* [Take Ines and go. Leave Ray with the fire and what food there is.] -> leave_ray
* [Build a travois and drag Ray with you] -> travois
* [Go alone. Ines stays with Ray.] -> go_alone

= leave_ray
~ lift(-2)
~ ines_trust -= 1
You leave him everything you can spare. A stack of firewood taller than he is. Half the food. {flare: One of the flares.} You lean the flare gun against the log next to him where he can reach it.
"Go on," he says. "Get out of here. Tell my son — tell him I said hi."
Ines hugs him for a long time. Then you walk away into the trees, and you don't look back, because if you looked back you wouldn't go.
-> walk_out

= go_alone
~ went_alone = true
"You're sure?" Ines says. "You'll come back?"
"I'll send someone. I promise."
She looks at you for a long time, the way her uncle will look at you one day, measuring. Then she nods, and turns back to the fire, and starts feeding it, stick by stick, as if that's the only job in the world.
-> walk_out

= travois
~ hurt(2)
~ chill(1)
Two long spruce poles, a crossbar, the tarp from what's left of the wing, lashed with snare wire. It takes three hours to build. It takes ten minutes of dragging to understand how slow it's going to be.
You make four kilometres before dark. Four. The road is forty.
~ day = 3
-> vitals -> second_night

=== second_night ===
# scene: yukon_camp_night
# mood: dark
# music: night
~ food = MAX(food - 1, 0)
~ day = 3
You eat what there is. The fire throws your shadows up into the spruce, enormous and wavering.
Late, after Ines is asleep, you hear it: something big moving in the timber beyond the firelight. Branches cracking. A huff of breath, deep, like a bellows. The smell comes next — wet dog, rotten meat, musk.
Grizzly. Late in the year, desperate to fatten before it dens, drawn by the smell of fish and rabbit and people.
{food >= 3: It's after the food. The food is in a pack hanging on a branch three metres from the fire, because you didn't think.}
* {food >= 3} [Throw the food pack as far from camp as you can] -> bear_food
* [Stand up, make yourself big, shout] -> bear_shout
* {rifle} [Get the rifle] -> bear_rifle
* {flares > 0} [Fire a flare at it] -> bear_flare
* [Stay absolutely still and let it decide] -> bear_still

= bear_food
~ bear_seen = true
~ food = 0
~ lift(-1)
You grab the pack and hurl it, overarm, out into the dark beyond the fire. The bear goes after it with a sound like a truck going through a fence.
You listen to it eat everything you had, for twenty minutes, in the dark. Then it goes away. You don't sleep. Nobody sleeps.
-> plane_day

= bear_shout
~ bear_seen = true
You stand up with a burning branch in each hand and roar. You don't know where the sound comes from. Ines wakes and roars too, banging the pot.
{food >= 3 and not first_night.task_shelter: -> bear_charge}
The huffing stops. Silence. Then the sound of something enormous turning, unhurried, and moving away downhill through the trees.
You don't sleep the rest of the night. But you're alive.
-> plane_day

= bear_charge
~ hurt(6)
It doesn't leave. It comes.
You will never remember all of it, which is probably a mercy. Fire and fur and a weight like a car. Ines screaming and screaming. A blow you don't feel until afterward. Then it's gone, as suddenly as it came, crashing away downhill with a burning branch smouldering in its fur.
You're on your back in the snow. Your left arm doesn't work. There's blood in your mouth.
-> vitals -> plane_day

= bear_rifle
~ bear_seen = true
You fire into the air. The shot is huge in the silent valley; it rolls back off the ridges three times. The bear goes, fast.
-> plane_day

= bear_flare
~ bear_seen = true
~ flares -= 1
# sfx: gunshot
The flare goes into the trees like a red comet and bursts in the snow behind the bear, and the whole valley lights up pink. The grizzly bolts.
You have {flares} flare{flares != 1:s} left now. You hope you won't need {flares == 1:it|them} for anything else.
-> plane_day

= bear_still
~ bear_seen = true
~ food = MAX(food - 2, 0)
You don't move. You don't breathe. It comes into the edge of the firelight — huge, silver-tipped, its small eyes catching the flame — and looks at you for a long moment. Then it takes the fish skeletons from beside the fire, and the rabbit skins, and goes.
-> plane_day
