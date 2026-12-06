# title: The House on Ashgrove Lane
# genre: Horror
# skin: footage
# blurb: Your brother went into the Hollis house with a camcorder three nights ago. The police found his car. You have his spare tapes, a flashlight, and until dawn.
# palette: #07080c,#2b2f3a,#ff4d4d
# hud: sanity:Sanity:10, battery:Battery:100, noise:The house notices:10
# items: flashlight:Flashlight, tape_theo:Theo's last tape, salt:Salt, key_brass:Brass key, music_box:Music box, photo:Family photo, knife:Kitchen knife

VAR sanity = 10
VAR battery = 55
VAR noise = 0
VAR ellie = 0
VAR flashlight = true
VAR tape_theo = false
VAR salt = false
VAR key_brass = false
VAR music_box = false
VAR photo = false
VAR knife = false
VAR watched_tape = false
VAR called_mara = false
VAR named_ellie = false
VAR mirror_broken = false
VAR theo_found = false
VAR matches = false

-> lane

=== function drain(n) ===
~ battery = MAX(battery - n, 0)

=== function scare(n) ===
~ sanity = MAX(sanity - n, 0)

=== function louder(n) ===
~ noise = MIN(noise + n, 10)

=== lane ===
# chapter: 1 ; The Lane
# scene: ashgrove_lane_exterior
# mood: fog
# music: wind
The camcorder's date stamp says OCT 31 1998, which is a lie. Theo set it two years ago as a joke and never fixed it, and now it is the last thing of his you have that still works the way he left it.
Ashgrove Lane ends where the streetlights give up. Past the last one there is a chain across the road, a sign so rusted it says only NO, and then the Hollis house, sitting in the fog like something that has been waiting a long time and does not mind waiting longer.
Theo's Corolla was towed on Tuesday. The deputy who called you was kind in the way people are kind when they have already decided how a story ends. Your brother is twenty-two. He makes videos about abandoned places for eleven hundred subscribers. He told them he would spend Halloween night locked inside the house where the Hollis family vanished in 1974, and he would upload the tape in the morning.
He never uploaded anything.
You have his flashlight, a camcorder battery you forgot to charge, a backpack you packed in the wrong order, and a phone with one bar of signal that flickers in and out like it is breathing.
* [Watch Theo's last upload on your phone first] -> lane_upload
* [Call Mara — she was supposed to come with you] -> lane_call
* [Go straight to the house. Every minute matters.] -> porch

= lane_upload
~ watched_tape = true
The video takes forever to buffer. When it plays, it is Theo, grinning into the lens in this exact spot, his breath steaming.
"Okay, chat. Hollis house. Family of four, gone in one night in seventy-four. Dinner still on the table when the cops came. The youngest, Ellie, was eight." He swings the camera toward the house. "Locals say if you go in, the house gives you a choice. Nobody agrees on what the choice is." He laughs. "So I'll find out."
At 4:12 there is a frame you have to pause. In the top-left window — the round one, under the roof — something pale is standing very close to the glass. Too small to be an adult.
You look up at the real house. The round window is dark.
You look back at the phone. The video now ends at 4:11.
~ scare(1)
+ [Go to the house] -> porch
+ [Call Mara] -> lane_call

= lane_call
~ called_mara = true
Mara picks up on the fifth ring. Theo's ex, your friend, the only other person who believed you when you said something was wrong.
"I can't," she says before you say anything. "I'm sorry. I drove to the end of the lane last night and I sat there for an hour and I couldn't get out of the car." A long breath. "Listen. When Theo was planning this he kept talking about the girl. Ellie. He said in every account, she's the one who decides. Not the house. Her. Be nice to her, okay? Whatever that means."
The line crackles. For a moment you hear something under the static, a child humming three notes, up and down. Then the call drops.
Your phone shows no signal at all now.
+ [Go to the house] -> porch

=== porch ===
# scene: hollis_house_porch
# mood: dark
# sfx: creak
The porch boards give under you like soft fruit. The front door is ajar exactly the width of a person, and there is a fresh scrape in the swollen wood where somebody forced it. Theo's sticker — a cartoon ghost with a camera — is slapped on the doorframe at eye height.
There is a second way in. Around the side, a cellar hatch lies flat against the earth, its padlock hanging open. And above you, a trellis of dead roses climbs to a second-floor window that has no glass left in it.
You lift the camcorder. The REC light glows. If something happens to you too, at least there will be a tape.
* [Go in through the front door, the way Theo did] -> foyer
* [Climb the trellis to the upstairs window] -> trellis
* [Check the cellar hatch first] -> hatch

= trellis
~ drain(5)
The rose canes are dead but the thorns are not. You climb anyway, flashlight in your teeth, and halfway up the trellis lurches away from the wall with a sound like a bone popping.
You make it. Barely. You tumble over the windowsill into a dark bedroom with flowered wallpaper, and lie there on a carpet that smells of fifty years of rain, listening to your heart slow down.
Somewhere below you, a door closes gently. Not slammed. Closed, the way you close a door when you don't want to wake someone.
~ louder(1)
-> nursery

= hatch
The cellar hatch is heavy and cold. You heave one side open and the smell that comes up is not rot, which you were braced for, but something worse because it is ordinary: wet earth, old pennies, cooking fat.
Stone steps go down into absolute black. Your flashlight shows the first six. The seventh is wet.
Something down there drips with the patience of a clock.
* [Go down into the cellar now] -> cellar_early
* [Close it. Not yet. Use the front door.] -> foyer

= cellar_early
~ drain(10)
~ scare(2)
~ louder(2)
You make it eleven steps before the hatch drops shut above you. You didn't hear it fall — one moment there is grey sky behind you and the next there is not.
The cellar is low and long. Shelves of jars with things in them that used to be peaches. A furnace like a crouched animal. And in the far corner, a chair facing the wall, the way you'd sit a child who had been bad.
The chair is empty. You are almost sure the chair is empty.
You find the stairs up into the house by feel, because your hands are shaking too hard to hold the light steady, and you come out through a door in the kitchen, gasping.
-> kitchen

=== foyer ===
# scene: hollis_foyer
# mood: dark
# music: drone
{foyer > 1: The foyer again. The house has rearranged itself very slightly since you were last here — or you have.}
{foyer == 1: The door swings shut behind you on its own weight, and the click of the latch is the loudest sound you've ever heard.}
The foyer is two storeys tall. A staircase curves up into darkness, its banister carved with vines that look, if you let them, like fingers. Family portraits line the wall going up: a father with a careful moustache, a mother who looks like she is about to say something, a boy of about twelve, and a girl of eight in a white collar who has been scratched out of every frame with something sharp.
To the left, a parlour. To the right, a dining room where — you can see from here — the table is still laid. Straight ahead, a corridor to the kitchen.
{noise >= 4: Somewhere upstairs, footsteps cross a room and stop directly above you.}
* [Look closer at the scratched-out portraits] -> portraits
* [Go into the dining room] -> dining
* [Go into the parlour] -> parlour
* [Go down the corridor to the kitchen] -> kitchen
+ {dining or parlour or kitchen} [Go upstairs] -> landing
+ {(dining and parlour) or kitchen} [Call out for Theo] -> call_out

= portraits
~ scare(1)
Up close you can see the scratches aren't random. Every one of them is the same word, carved over and over until the girl's face is gone: SORRY SORRY SORRY SORRY.
On the last portrait, near the landing, the word is different. It's fresh, pale wood showing through the dark varnish, and the handwriting is one you've known since you were six years old.
THEO WAS HERE. DON'T LET HER BE ALONE.
{called_mara: Mara's voice in your head: be nice to her.}
-> foyer

=== call_out ===
~ louder(3)
# sfx: knock
"THEO!"
Your voice goes up the stairwell and does not come back.
Then, from every direction at once — the walls, the floor, the cold grate of the fireplace — three slow knocks. Exactly the rhythm Theo used to knock on your bedroom door when you were kids. Knock. Knock-knock.
The house has heard you. It has listened to the way you said his name, and it is letting you know that it knows what he means to you.
~ scare(2)
-> foyer
