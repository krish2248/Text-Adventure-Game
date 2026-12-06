=== landing ===
# chapter: 2 ; The House Breathes
# scene: hollis_upstairs_landing
# mood: dark
# music: drone
The stairs complain under every step, and every complaint is answered by a creak somewhere else in the house, as if the house is repeating what you say to make sure it heard you correctly.
The upstairs landing runs the length of the house. Four doors. A narrow one at the end with a round brass knob, like a cupboard door, which has to be the attic. The master bedroom, its door open on a black that your flashlight doesn't quite enter. A door with a hand-painted sign, KEEP OUT THIS MEANS YOU, which must be Daniel's. And a door painted pale yellow, with a crooked paper star taped to it.
{noise >= 6: At the far end of the landing, the attic door is open an inch. It was closed a moment ago.}
-> landing_hub

= landing_hub
* [The master bedroom] -> master
* [Daniel's room] -> daniel
* [The yellow door with the paper star] -> nursery
+ {nursery and (master or daniel)} [Go back downstairs] -> foyer_return
+ {nursery} [Try the attic door] -> attic

=== foyer_return ===
# scene: hollis_foyer
# mood: dark
The foyer is darker than you left it. The front door, which you could swear you left closed, now stands wide open on the grey fog of the lane. Cold air pours in. Freedom, offered like a dare.
To the right, the corridor to the kitchen and the latched cellar door.
* [Walk out. Go home. Let someone else find him.] -> walk_away
* [Close the door. You're not leaving without Theo.] -> foyer_close

= foyer_close
~ ellie += 1
You shut the front door with both hands, and lean your forehead on the wood, and breathe.
From somewhere above, faint, delighted, a child laughs. Not cruelly. The way kids laugh when someone they like has decided to stay and play after all.
-> kitchen

=== master ===
# scene: hollis_master_bedroom
# mood: dark
The master bedroom is tidy in the way of people who believed tidiness was a kind of goodness. The bed is made, tight enough to bounce a coin on. Two pairs of slippers side by side. A dressing table with a hairbrush still threaded with long grey hair, and a jewellery box inlaid with mother-of-pearl.
On the nightstand on the mother's side, a diary bound in green leather. On the father's side, a belt, coiled like a sleeping snake.
* [Open the jewellery box] -> master_box
* [Read the diary] -> master_diary
+ [Leave the room] -> landing.landing_hub

= master_box
~ key_brass = true
The jewellery box opens with a bright, thin tinkle that makes you jump — a few notes of a lullaby before it runs down. It's empty of jewellery. All that's left inside, nestled in the velvet groove meant for a ring, is a small brass key with a star-shaped head.
It's not a door key. It's too small, too pretty. It's the kind of key you use to wind something.
-> master

= master_diary
~ scare(1)
Most of the diary is grocery lists and church dates. The last entries are different. The handwriting gets smaller and smaller until it is hard to read.
Oct 30. Ellie broke the music box. Mother's music box. I shouted. I shouldn't have shouted. Arthur heard.
Oct 31. Arthur put her in the cellar after supper. "One night." I hid the key to the box so I could fix it for her and give it back at breakfast and say I was sorry I shouted. I hid it in my own jewellery box like a coward.
Nov 1. Arthur went down at six. He didn't come up for a long time.
Nov 1. The house is wrong. Daniel won't come out of his room. Arthur sits at the table with his plate and doesn't eat. I keep laying a place for her. I keep laying a place.
The last page has only one line, pressed so hard the pen went through: I never said it. I never said it to her.
-> master

=== daniel ===
# scene: hollis_boys_bedroom
# mood: dark
Daniel's room is a twelve-year-old's museum. Model planes hanging on fishing line, turning slowly in a draft you can't feel. A poster of the moon landing. A transistor radio. Comic books in stacks.
On the desk, a notebook open to a page of careful drawings: the house, cut away like a dollhouse, every room labelled. Kitchen. Parlour. Cellar. And beneath the cellar, drawn smaller and darker, a seventh room that isn't in any floor plan, with a door behind the furnace.
In the margin, a boy's handwriting: She says it's where she keeps her friends. She says I can visit if I'm nice.
* [Tear out the map] -> daniel_map
* [Look under the bed] -> daniel_bed
+ [Leave the room] -> landing.landing_hub

= daniel_map
You fold the map into your pocket. Behind the furnace. You know where you're going now, even if you don't know what you'll find there.
-> daniel

= daniel_bed
~ scare(2)
~ louder(1)
You kneel and shine the light under the bed.
A boy is lying there on his side, looking back at you. Twelve years old, freckles, perfectly still, his eyes wide and wet and fixed on yours, and he puts one finger to his lips. Shhh.
Then a man's footsteps cross the landing outside, heavy and unhurried, and stop at the door.
You don't breathe. The boy under the bed doesn't breathe. The footsteps wait, and wait, and walk on.
When you look under the bed again, there's only dust and a single comic book: a ghost story, of course.
-> check -> daniel

=== nursery ===
# scene: hollis_nursery
# mood: eerie
# music: drone
{porch.trellis: You're back in the flowered room you climbed into — you didn't realise, in the dark, that it was hers.}
The yellow room is a little girl's room in 1974: flowered wallpaper, a bed with a candlewick spread, a dollhouse that's a copy of this very house. Every doll in the dollhouse has been placed at the dining table. There's a tiny fifth chair, empty.
A round window under the roof lets in the grey light of the lane. It's the window from Theo's video.
Sitting on the bed, swinging her legs, is a girl in a white collar.
She is not see-through. That's what you'll remember later. She looks exactly as solid as you do, and she is eight years old, and she is looking at your camcorder with the frank interest of a child who has never seen one.
"Are you here to play?" she says. "The last one was nice. He said he'd stay."
-> ellie_talk

= ellie_talk
* ["You must be Ellie. I'm Theo's sister."] -> ellie_name
* ["Where is he? What did you do to him?"] -> ellie_demand
* [Say nothing. Raise the camcorder and film her.] -> ellie_film
* {salt} [Throw the salt at her] -> ellie_salt

= ellie_name
~ named_ellie = true
~ ellie += 2
Her face does something complicated. Then she smiles, wide and gap-toothed, exactly like the photograph.
"Nobody says my name," she says. "They're not allowed. Daddy said." She draws her knees up. "Theo said it too. He said it lots. He's downstairs with the others. He's my best friend now."
-> ellie_more

= ellie_demand
~ ellie -= 1
~ louder(2)
The room gets colder so fast your breath clouds. Her legs stop swinging.
"I didn't do anything," she says, in the flat voice of a child who has been accused of things before. "He wanted to stay. Everyone wants to stay. Nobody wants to stay."
The paper star on the door outside rustles, though there is no wind.
-> ellie_more

= ellie_film
~ drain(10)
On the flip-out screen, the bed is empty.
You lower the camera. She's still there, watching you, head tilted.
"It doesn't see me," she says. "Theo's didn't either. I don't come out in pictures any more. Daddy scratched me out." A pause. "Can I hold it?"
* [Let her hold the camcorder] -> ellie_hold
* ["Maybe later."] -> ellie_more

= ellie_hold
~ ellie += 2
~ drain(10)
You hand it to her. It doesn't fall through her hands. She holds it the way children hold kittens, terrified of dropping it, and points it at you, and giggles at the little red light.
"You look sad in it," she says, and hands it back.
Later, when you watch the tape, you will find thirty seconds of footage of yourself, filmed from about four feet off the ground, by someone the camera can't see.
# achievement: camera_shy ; Camera Shy ; Let Ellie hold the camera.
-> ellie_more

= ellie_salt
~ ellie -= 3
~ louder(3)
~ scare(1)
The salt hits her like gravel hits a window. She doesn't vanish. She flinches, and covers her face with both hands, and when she lowers them she is crying, a small furious child crying.
"That's what Daddy does," she screams. "That's what he DOES!"
The dollhouse slams shut. Every door in the real house slams shut with it, one after another, like dominoes going down the stairs.
When the echo stops, the bed is empty and the salt on the floor has been swept into the shape of a word. MEAN.
-> check -> nursery_after

= ellie_more
{ellie >= 2: "Do you want to see my friends?" she says. "They're in the seventh room. Under the floor. Theo's there. Everyone's there."}
{ellie < 2: "You're like Daddy," she says quietly. "You'll find the seventh room anyway. Everyone does." She turns her face to the wall.}
* {photo} [Show her the photograph from the dining room] -> ellie_photo
* {music_box} [Show her the music box] -> ellie_box
* [Ask her about the night in the cellar] -> ellie_cellar
+ [Tell her you're going to bring Theo home] -> nursery_after

= ellie_photo
~ ellie += 2
She takes the photograph and holds it close to her face, the way short-sighted children do.
"That's me," she whispers. "That's me. Mummy kept it." She traces her own face with her finger. "I thought he scratched out all of them."
She tries to give it back. You tell her to keep it. She holds it against her chest, and for a moment the room is warm.
# achievement: kind_stranger ; Kind Stranger ; Gave Ellie the only picture of herself.
-> ellie_more

= ellie_box
~ ellie += 1
Her eyes go huge. She reaches for the music box, then pulls her hands back and puts them behind her, like she's been slapped for reaching before.
"I'm not allowed," she says. "I broke it. I only wanted to hear it. It doesn't play anymore. The key's gone." Her voice drops. "Mummy took the key so I couldn't."
{key_brass: You think of the small brass key in your pocket, the one with the star-shaped head.}
-> ellie_more

= ellie_cellar
~ scare(1)
"It was dark," she says simply. "And cold. I said sorry through the door lots of times. I said it till it was morning. I thought if I said it enough someone would come and say it back."
She picks at the candlewick bedspread.
"Nobody said it back. Then everybody was sad forever. And now I keep everybody so nobody has to go away like I did." She looks up at you. "That's fair, isn't it?"
-> ellie_more

=== nursery_after ===
# scene: hollis_nursery
# mood: dark
{ellie >= 3: Ellie is sitting cross-legged on the floor now, playing with the dollhouse, humming three notes, up and down. She doesn't look up, but she says, "The door behind the furnace. Don't let Daddy see you."}
{ellie < 3 and ellie >= 0: The room is empty, but the dollhouse's tiny cellar door is open.}
{ellie < 0: The room is empty and the window is frosted over from the inside. Written in the frost: GO AWAY THEN.}
-> landing.landing_hub

=== attic ===
# scene: hollis_attic
# mood: dark
~ louder(1)
The attic door opens onto a steep, narrow stair and then a long low space under the slates, full of trunks and the silhouettes of furniture under sheets.
In the middle of the floor, in a ring of melted candle stubs, is a tripod. Theo's. The camera is gone but the tripod is still set up, pointed at the round window, at the exact spot where, in his video, something pale stood looking down at the lane.
Around the tripod, scratched into the floorboards over and over by someone who wasn't twelve years old and wasn't eight, are the words: THE HOUSE ALWAYS GIVES YOU A CHOICE.
And under that, smaller: CHOOSE HER.
~ scare(1)
* [Search the trunks] -> attic_trunks
+ [Go back down] -> landing.landing_hub

= attic_trunks
~ drain(5)
The trunks hold the leftovers of a family: winter coats, a christening gown, a stack of report cards. Daniel: Excellent. Daniel: A credit to his family. Ellie: Easily distracted. Ellie: Talks too much. Ellie: Seems lonely.
At the bottom of the last trunk, wrapped in a cardigan, is a box of kitchen matches.
They're old. They might still strike.
* [Take the matches]
    ~ matches = true
    You pocket them. If it comes to it, you could end this house the old-fashioned way.
    -> attic
* [Leave them]
    You put the cardigan back over them, gently, like tucking someone in.
    -> attic
