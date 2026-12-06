=== cellar_stairs ===
# chapter: 3 ; Below
# scene: hollis_cellar_stairs
# mood: dark
# music: tension
~ drain(10)
The hook comes out of the eye with a sound like a tooth coming loose. Behind the door, stone steps go down, worn into dips in the middle by a hundred years of feet.
Your flashlight seems weaker here. The camcorder's battery meter has dropped a bar since you opened the door, as if the dark down there is thirsty and has started drinking.
{battery <= 30: The meter is blinking now. You don't have long.}
-> cellar

=== cellar ===
# scene: hollis_cellar
# mood: dark
# music: tension
{cellar == 1 and not porch.cellar_early: The cellar is low and long, shelves of jars gone cloudy, a furnace like a crouched iron animal in the middle of the floor.}
{cellar == 1 and porch.cellar_early: You're back in the cellar where the hatch dropped shut on you. The chair is still facing the wall.}
In the far corner, a small wooden chair sits facing the wall. Somebody put a child there to think about what she'd done. The floor in front of the chair is worn pale, two small scuffed patches where her feet must have swung.
Behind the furnace, a shadow is deeper than the others. A door, low and narrow, painted the same grey as the wall so you'd never see it unless you knew.
{noise >= 6: And from the stairs behind you, slow and heavy: footsteps coming down.}
-> cellar_hub

= cellar_hub
{battery <= 0: -> lights_out}
* [Look at the chair] -> cellar_chair
* [Turn off the flashlight to save battery and listen] -> cellar_listen
+ {noise >= 6} [Face whatever is coming down the stairs] -> father
+ {noise < 6} [Go to the door behind the furnace] -> seventh_door

= cellar_chair
~ scare(1)
~ drain(5)
There are marks on the wall in front of the chair, scratched at the height of a child's hand. Tally marks, dozens of them, the way prisoners count days. Except this child was only here for one night. She wasn't counting days. She was counting how many times she said sorry.
Under the tallies, the last thing she wrote, in a careful, practising hand: I'M SORRY I'M SORRY PLEASE SAY IT BACK.
-> check -> cellar_hub

= cellar_listen
~ battery = MIN(battery + 10, 100)
You click off the light. The dark is total, the kind you can feel on your eyeballs.
You hear the furnace ticking as it cools, though it hasn't been lit in fifty years. You hear water. You hear, very faintly, from behind the grey door, a music box trying to play: three notes, up and down, and a grinding stop. Three notes, and stop.
And you hear breathing that isn't yours, close, at the height of your waist. Small breaths. Someone small standing right next to you in the dark, keeping you company.
{ellie >= 2: A cold little hand slips into yours, holds on for three heartbeats, and lets go.}
{ellie < 2: It doesn't touch you. It just breathes, and waits, and listens to you breathe.}
You turn the light back on. The camcorder says you've saved a little power. Nothing is next to you.
~ scare(1)
-> check -> cellar_hub

=== father ===
# scene: hollis_cellar
# mood: danger
# music: tension
# sfx: footsteps
He comes down the stairs the way he must have come down on the morning of the first of November: slowly, because he already knew.
Arthur Hollis is tall, in a cardigan and pressed trousers, and he has no face your flashlight can hold. The beam slides off where his face should be, like water off oilcloth. But you know where he's looking. He's looking at the chair.
"She'll learn," he says, in the radio voice. "One night never hurt anyone." And then, as if reading it off a card he's read ten thousand times: "One night never hurt anyone. One night never hurt anyone."
He turns toward you.
* {salt} [Pour a line of salt across the floor between you] -> father_salt
* {knife} [Hold out the knife] -> father_knife
* ["It did hurt her. She's still down here. You never said sorry."] -> father_truth
* [Run for the door behind the furnace] -> father_run

= father_salt
~ louder(-2)
You pour the salt in a white line across the stone. He stops at it like a dog at the end of a chain.
He stands there on the other side, his no-face turned to you, for a long time. Then he walks to the little chair and sits down on the stairs beside it with his big hands hanging between his knees.
You don't wait to see what he does next.
-> seventh_door

= father_knife
~ scare(3)
~ louder(2)
You hold the knife out. It's a ridiculous gesture, and you both know it.
He keeps walking. The cold that comes off him gets into the blade, and the metal frosts white, and then it's too cold to hold. It clatters to the floor. Your fingers are blue.
He walks straight through you.
It's like being dropped into a lake in January. For a moment you are eight years old and alone in the dark and saying sorry, sorry, sorry, and nobody is coming. Then you're on your knees on the stone, gasping, and he is gone up the stairs again, and you can't stop shaking.
~ knife = false
-> check -> seventh_door

= father_truth
~ ellie += 1
He stops.
For the first time his voice changes. It goes small. "I went down at six," he says. "I had the key in my hand. I was going to say it. I was going to say I was too hard on her." His big shoulders drop. "She was so cold. I didn't say it. I couldn't say it to her like that."
He stands aside from the furnace.
"Somebody has to," he says. "I can't. I've tried for fifty years. It won't come out."
# achievement: hard_truth ; Hard Truth ; Told Arthur Hollis what he did.
-> seventh_door

= father_run
~ scare(2)
~ drain(10)
You run. He doesn't hurry. He doesn't need to. The cellar is longer when you run in it; you can feel it stretching under your feet like taffy.
You reach the grey door with his cold on the back of your neck and throw yourself through it.
-> check -> seventh_door

=== seventh_door ===
# scene: hollis_seventh_door
# mood: eerie
# music: drone
{battery <= 0: -> lights_out}
~ drain(5)
The grey door opens inward onto a corridor that can't be there. It runs under the garden, under the lane maybe, lined with flowered wallpaper — her wallpaper — peeling in long tongues. Every few steps there's a framed photograph on the wall, and every photograph is of a different person standing in this same corridor, smiling a fixed, polite smile. A milkman in a cap. A teenage couple in seventies flares. A woman with a clipboard. A boy with a skateboard. Guests.
The last photograph is of Theo. He's holding his camera and grinning his crooked grin, and his eyes are frightened.
The frame beside his is empty. The little brass plate under it is already engraved with your name.
* [Keep going] -> seventh_room
* [Take Theo's photograph off the wall] -> seventh_photo

= seventh_photo
~ ellie -= 1
~ louder(1)
It doesn't come off. You pull, and the wall pulls back, and from the end of the corridor a child's voice says, hurt: "That's MINE."
You let go.
-> seventh_room

=== seventh_room ===
# chapter: 4 ; The Seventh Room
# scene: hollis_seventh_room
# mood: eerie
# music: drone
{seventh_door.seventh_photo == 0 and noise <= 2: -> quiet_achievement ->}
{battery >= 50: -> lights_achievement ->}
The seventh room is a little girl's idea of a party. Paper chains in every colour, faded to the same grey. A long low table with a lace cloth, laid for tea with doll's china. Around it, in chairs much too small for them, sit the guests: the milkman, the teenagers, the woman with the clipboard, the skateboard boy — all perfectly still, all smiling the polite photograph smile.
At the head of the table sits Ellie, and next to her, holding a doll's teacup with both hands, sits your brother.
"Theo."
He turns his head. It's slow, like moving through syrup. But it's him — stubble, Halloween hoodie, the scar on his chin from when you pushed him off a swing when he was five.
"Hey," he says, thick. "You came. You shouldn't have come. She doesn't let anyone go." He looks at Ellie with a tenderness that breaks your heart. "She can't. She's so scared of being alone."
Ellie is watching you. {ellie >= 3: She looks hopeful.} {ellie < 3 and ellie >= 1: She looks wary.} {ellie < 1: She looks like the house: patient, and cold.}
"The house always gives you a choice," she says. "You can stay with him. Or you can go and he stays. Somebody always stays."
-> finale

= quiet_achievement
# achievement: quiet_mouse ; Quiet as a Mouse ; Reached the seventh room without the house noticing you.
->->

= lights_achievement
# achievement: night_vision ; Night Vision ; Reached the seventh room with half your battery left.
->->

=== finale ===
* {music_box and key_brass and ellie >= 2} [Kneel down. Wind the music box. Say what nobody ever said to her.] -> ending_seventh_room
* [Grab Theo's hand and run] -> run_for_it
* ["Let him go. Keep me instead."] -> ending_swap
* ["Then we'll both stay. Together."] -> ending_new_tenant
* {matches} [Strike a match and set the paper chains alight] -> ending_burn
* {not (music_box and key_brass)} ["I'm sorry, Ellie. I'm sorry nobody came."] -> sorry_without_box

= sorry_without_box
~ ellie += 1
Her lip trembles. For a moment the paper chains stir with colour — red, blue, yellow — and the polite smiles of the guests slip, and someone at the table, the woman with the clipboard, lets out a long sigh like someone waking up.
Then it fades. Ellie shakes her head.
"You're not the one who has to say it," she says. "And it doesn't play. It doesn't play anymore." She points at the empty air where a music box should sit on the table. "It never plays."
You think of the parlour, and the box with the empty star-shaped keyhole, and the jewellery box upstairs. You should have brought them. You might still be able to — if the house lets you leave this room. {ellie >= 3: She sees you thinking it. "Go and get it," she says, very quietly. "I'll wait. I'm good at waiting."}
* {ellie >= 3} [Go back up for the music box and the key] -> fetch_box
* [Grab Theo's hand and run] -> run_for_it
* ["Let him go. Keep me instead."] -> ending_swap

= fetch_box
~ drain(25)
~ scare(2)
You run. Corridor, cellar, kitchen, foyer, stairs, parlour, bedroom. The house does not stop you. It does something worse: it makes every room longer, every staircase steeper, so that the camcorder's battery bleeds away step by step and your lungs burn.
{battery <= 0: -> lights_out}
~ music_box = true
~ key_brass = true
But you get them. The music box under your arm, the brass key in your fist, and you come back down the stairs into the cellar, past the little chair, and the father standing beside it with his head bowed, and through the grey door, and she is still waiting at the head of the table, exactly where she promised.
-> ending_seventh_room

=== run_for_it ===
# mood: danger
# music: tension
# sfx: footsteps
You grab Theo's wrist. It's freezing, but it's him, solid, and when you pull, he comes — stumbling, his legs stiff from three nights in a child's chair.
"No," says Ellie. "No no no NO—"
{ellie >= 2 or noise < 5: -> run_escape}
-> run_caught

= run_escape
The corridor stretches, but not much. Behind you, Ellie is crying, not screaming, and the photographs on the walls are turning to watch you go, but nothing grabs you. Maybe she doesn't have it in her to grab someone who was kind to her.
Cellar. The father, standing aside. Kitchen. The front door, open on a sky that is turning grey-pink.
You stumble out onto the porch with Theo and fall down the steps into wet grass, and lie there in the dawn, both of you laughing and sobbing at once.
When you look back, there is a small pale face in the round window under the roof. It lifts a hand. Then it's gone.
-> ending_brothers_keeper

= run_caught
The corridor stretches. And stretches. The photographs on the walls turn their heads to watch you, and their polite smiles widen, and the floor tilts upward so you are running uphill, and Theo gets heavier and heavier, until you aren't pulling him anymore — you're holding a doll's teacup, and you're sitting in a chair much too small for you, and Ellie is pouring you tea from a pot that has been empty for fifty years.
"There," she says, satisfied. "Everybody stays."
~ sanity = 0
-> found_footage

=== ending_seventh_room ===
# scene: hollis_seventh_room
# mood: calm
# music: silence
# sfx: chime
You kneel so you're at her height. You fit the little brass key into the star-shaped hole, and turn it, and turn it, and set the music box on the lace tablecloth in front of her.
It plays. Three notes, up and down, and then the rest of the tune that she never got to hear, thin and silvery and slightly out of tune after fifty years in a dark parlour.
Ellie stares at it.
"You were eight," you say. "You broke a music box. That's all. It wasn't your fault you were cold and nobody came. Your dad should have come. Your mum should have come. I'm sorry they didn't. I'm sorry nobody said it. I'm sorry, Ellie. I'm so sorry."
For a long moment nothing happens except the music.
Then, at the doorway, there are footsteps, and it's her mother — grey hair, an apron, a face streaming with tears — and behind her a boy of twelve with freckles, and behind them, filling the door, a tall man who has finally found his face, and it's crumpled like a child's.
"Sorry," they say, all of them, over each other, clumsy and desperate. "Sorry, sorry, Ellie, sorry, we're sorry."
Ellie bursts into tears and runs to them.
The paper chains bloom with colour. The guests at the tea table stand up one by one, stretching like people after a long drive, and nod to you politely, and walk out through a door that wasn't there before, into a light you can't look at directly. Theo stands up too, rubbing his face, entirely himself.
The last thing you see before the room folds away like a pop-up book is Ellie, on her father's hip, looking back at you over his shoulder. She waves. You wave back.
You wake up on the front lawn of an empty lot on Ashgrove Lane, Theo snoring beside you in the wet grass, the music box in your arms. There is no house. There's a foundation, and dandelions, and a lot of morning.
# ending: seventh_room ; The Seventh Room ; secret
{sanity >= 8: -> steel_achievement ->}
-> END

= steel_achievement
# achievement: nerves_of_steel ; Nerves of Steel ; Finished with your sanity almost untouched.
->->

=== ending_brothers_keeper ===
# scene: ashgrove_lane_dawn
# mood: dawn
# music: wind
You drive Theo to the hospital in your car, him wrapped in your coat, talking too fast. He's dehydrated, he has frostbite on two fingers, and he can't remember three days. The doctors are delighted. Theo isn't.
"She's still there," he keeps saying. "She's still on her own. We have to go back."
You tell him no. You tell him you'll never go back. You mean it.
A week later, a padded envelope arrives at your apartment with no stamp. Inside is a MiniDV tape. On it is thirty minutes of footage of an empty tea party in a room with paper chains, filmed from about four feet off the ground. At the very end, a small voice says, "Come back and play," and the tape goes to snow.
Theo watches it eleven times. You find him at three in the morning with his car keys in his hand.
# ending: brothers_keeper ; Brother's Keeper ; good
-> END

=== ending_swap ===
# scene: hollis_seventh_room
# mood: eerie
# music: drone
"Let him go," you say. "Keep me."
Ellie looks at you for a long time with her head on one side.
"Will you stay forever?" she says. "Really forever? Not like the others who say it and then try to run?"
"Really forever."
She takes Theo's teacup out of his hands and gives it to you. Theo is already fading at the edges, dazed, being drawn back up the corridor like a kite on a string. He's shouting your name. He's fighting it. It doesn't matter.
He wakes on the porch at dawn with no memory of the last three days and a camcorder in his lap, and on the tape is you, at a tea table, smiling a polite photograph smile.
Years later, Theo is the one who comes down Ashgrove Lane with a flashlight, older and greyer and not afraid of anything anymore, looking for you. The house always gives you a choice.
{ellie >= 3: But Ellie has a friend now, a real one, who reads her stories and teaches her card games and tells her, every night, that none of it was her fault. Some nights, that's almost enough.}
# ending: the_swap ; The Swap ; bad
-> END

=== ending_new_tenant ===
# scene: hollis_seventh_room
# mood: eerie
# music: drone
You pull out the last little chair and sit down next to your brother. You take his cold hand under the table.
"Okay," you say to Ellie. "We'll stay. Both of us. You won't be alone."
Theo starts to cry. Ellie claps her hands.
It isn't so bad, after the first while. Time stops meaning much. Ellie likes stories, and Theo is good at them, and you are good at the voices. Sometimes new guests come down the corridor with flashlights and camcorders, and you all sit very still and smile your polite photograph smiles while Ellie decides whether she likes them.
On your brass plate in the corridor, under your photograph, someone has added two words in pencil, in a careful, practising hand: NEW FRIEND.
# ending: new_tenant ; New Tenants ; bad
-> END

=== ending_burn ===
# scene: hollis_house_fire
# mood: embers
# music: fire
# sfx: thunder
The first match snaps. The second flares, and the paper chains go up like they've been waiting fifty years for it.
Ellie screams — a real child's scream, high and terrified — and the guests stand up from the table all at once, and the whole room becomes fire and smoke and the smell of old paper, and you grab Theo's hand and you run.
Something in the house breaks as you go, a sound like a huge animal dying.
You get out. You stand in the lane with your back against the chain and the rusted NO sign and watch the Hollis house burn to its foundations with the dawn coming up behind it.
Theo doesn't come out with you.
You were holding his hand. You're sure you were holding his hand, all the way up the corridor, all the way through the cellar. When you look down on the lane, you're holding a child's doll, its face scratched away.
The fire department finds no bodies. They find a foundation, and a cellar, and in the cellar, a little wooden chair facing the wall, entirely unburned.
# ending: burn ; Burn It Down ; bad
-> END

=== walk_away ===
# scene: ashgrove_lane_exterior
# mood: fog
# music: wind
You walk out. Down the porch steps, through the fog, under the chain with the rusted sign, and you don't look back, because you know what you'd see in the round window under the roof.
You tell the police everything. They nod. They write it down. They don't go in.
Three weeks later, a padded envelope with no stamp arrives at your apartment. Inside is a MiniDV tape labelled in Sharpie, in Theo's handwriting: NIGHT 4.
You don't watch it. You put it in a drawer. Some nights you take it out and hold it and listen, and you're almost sure you can hear, very faintly from inside the plastic, three notes on a music box, up and down, and a grinding stop.
# ending: walk_away ; Walk Away ; neutral
-> END

=== lights_out ===
# scene: hollis_cellar
# mood: dark
# music: tension
# sfx: click
The camcorder's battery icon blinks, and blinks, and goes out. Then your flashlight dims to a brown coil and dies.
The dark comes in like water.
You stand very still. You can hear the furnace ticking. You can hear something small breathing next to you, and something large breathing on the stairs. You try to remember which way the door is, and you can't, because in the dark every direction is the same direction.
"It was dark," says a small voice, quite close, as if she is explaining something. "And cold. I said sorry lots of times." A cold little hand finds yours. "It's all right. I'll stay with you. I know how."
They find your car two weeks later at the end of Ashgrove Lane, next to where they found Theo's.
# ending: lights_out ; Lights Out ; bad
-> END

=== found_footage ===
# scene: hollis_seventh_room
# mood: danger
# music: drone
# sfx: static
At some point you stop being sure whether you're filming the house or the house is filming you.
The camcorder is still in your hand. On the flip-out screen you see yourself from across the room, sitting very straight in a little chair, smiling a polite photograph smile. You raise your hand. On the screen, nobody raises a hand.
The REC light glows.
Months later, a fourteen-year-old with a YouTube channel finds a camcorder in the weeds at the end of Ashgrove Lane. The tape inside is three hours long. Most of it is darkness, and breathing, and a woman's voice saying her brother's name. The last ten minutes are a tea party.
It gets four million views. Everybody agrees it's fake.
The comments are full of people saying they're going to go and find the house.
# ending: found_footage ; Found Footage ; bad
-> END
