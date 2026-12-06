=== check ===
{sanity <= 0: -> found_footage}
->->

=== dining ===
# scene: hollis_dining_room
# mood: eerie
# music: drone
The table is laid for five.
Four places have plates under a fur of grey dust: roast gone to black leather, peas like gravel, a gravy boat with a skin on it as thick as a book cover. Fifty years of dinner nobody finished.
The fifth place, at the end of the table, is clean. Not dusted — clean. A child's plate with a rabbit painted on the rim, a fork and spoon laid out with care. The chair is pulled back a little, as though someone just got up, or is about to sit down.
There's a place card in front of each plate in looping handwriting. Father. Mother. Daniel. Ellie.
The fifth card, at the clean place, has been written much more recently, in pencil, by a child who is still learning her letters: FOR THE NEW FRIEND.
* [Look at the sideboard drawers] -> dining_drawer
* [Sit down in the clean chair] -> dining_sit
* [Put the "new friend" card in your pocket and leave] -> dining_card
+ [Back to the foyer] -> foyer

= dining_drawer
~ photo = true
Most of the drawers hold linen gone yellow. The bottom one sticks, then gives with a shriek, and inside, face-down under a folded tablecloth, is a framed photograph.
It's the family on the front steps of this house, summer, everyone squinting. The father with his hand heavy on the boy's shoulder. The mother holding a music box like a trophy. And Ellie, at the edge of the picture, half out of frame, her face unscratched and turned toward the camera with a hopeful, gap-toothed smile, as though she was hoping the photographer would notice her.
This is the only picture in the house where she still has a face. Someone hid it rather than destroy it.
You put it in your backpack, carefully. # achievement: kept_photo ; The Only Picture ; Found the photograph nobody scratched.
-> dining

= dining_sit
~ scare(1)
~ ellie += 1
You sit. The chair is small for you, and colder than it should be.
For one breath, nothing. Then the air across the table changes, the way air in a room changes when someone walks in behind you. The candles in the dead candelabra don't light, but their shadows lean toward you.
Very close to your left ear, delighted, a little girl whispers: "You came for dinner."
When you turn, there's nobody. But the rabbit plate in front of you now has something on it: three wrapped butterscotch sweets, the kind your grandmother kept in her purse, so old the wrappers have gone brittle.
It's a gift. You understand that it's a gift. You don't eat them, but you put them in your pocket, and somewhere in the house, someone small claps their hands once.
-> check -> dining

= dining_card
~ louder(1)
You slip the card into your jacket. The moment you do, every place card on the table falls flat at once, a sound like a deck of cards being shuffled.
Except Ellie's. Hers stands up. It turns, slowly, a quarter-circle, until the name faces you.
You get the feeling that you've been signed for, like a parcel.
-> foyer

=== parlour ===
# scene: hollis_parlour
# mood: dark
# music: drone
The parlour is where the family must have sat in the evenings: a piano under a sheet, a radio cabinet as big as a coffin, armchairs arranged around a fireplace whose mouth is stuffed with old newspapers. Above the mantel hangs a tall gilt mirror, its silver gone leprous at the edges.
In your flashlight the mirror shows you the room, and you in it, and the camcorder's little red light like a wound on your chest.
On the piano lid, under a cone of dust, sits a music box: painted wood, a dancer on a spring, the dancer's head missing. It's the same box the mother was holding in the photo, or one exactly like it.
* {not music_box} [Take the music box] -> parlour_box
* [Turn on the old radio] -> parlour_radio
* [Look into the mirror for a while] -> parlour_mirror
+ [Back to the foyer] -> foyer

= parlour_box
~ music_box = true
The music box is lighter than you expect. When you tilt it, something inside rattles, and the base has an empty, star-shaped keyhole where a winding key should go.
Someone has taped a scrap of paper inside the lid, in adult handwriting: Ellie — this is NOT a toy. You will NOT touch it again.
And under that, in pencil, very small: i only wanted to hear it.
-> parlour

= parlour_radio
~ drain(3)
~ louder(1)
The radio has no cord. You turn the dial anyway because your hand does it before you can stop it.
The valves glow orange. Static, then a voice so clear it could be in the room — a man's voice, measured, the voice of someone who has never had to raise it to be obeyed.
"...will sit there and think about what she did. No. No, Ruth, she will learn. One night in the cold never hurt anyone. I spent worse nights at her age."
A woman's voice, small: "It's Halloween, Arthur."
"Then she'll remember it."
The valves go dark. The radio is cold to the touch, as if it has been cold for fifty years, which of course it has.
~ scare(1)
-> check -> parlour

= parlour_mirror
In the mirror, the parlour is as it was: dusty, sheeted, dead.
Then you notice your reflection isn't holding the camcorder. Its hands hang empty at its sides. And behind it, in the reflected room, the armchairs are full: a man reading a newspaper, a woman knitting, a boy with his knees drawn up, all perfectly still. All looking at the mirror-you, not at you.
Your reflection opens its mouth. No sound. It mouths three words, slowly, so you can read them: SHE IS DOWNSTAIRS.
* [Smash the mirror] -> parlour_smash
* [Whisper back: "I know. I'm going to find her."] -> parlour_whisper
* [Back away slowly] -> parlour

= parlour_smash
~ mirror_broken = true
~ louder(3)
~ scare(1)
# sfx: glass
You swing the flashlight. The mirror bursts in a long slow shower of silver and the whole house flinches — you feel it in the floorboards, a shudder like a dog shaking off water.
Behind the empty frame there is only bare plaster, and on the plaster, in old brown paint, a child's height chart. Lines and dates going up the wall. The last line, ELLIE OCT 1974, is low. Lower than you expected. She was small for eight.
Every door on the ground floor slams at once.
# achievement: bad_luck ; Seven Years Bad Luck ; Broke the parlour mirror.
-> check -> parlour

= parlour_whisper
~ ellie += 1
Your reflection tilts its head, considering you. Then it smiles — Theo's crooked smile, on your face — and nods once.
The family in the mirror turn their heads, all together, to look at the door that leads down to the kitchen and the cellar beneath it.
When you look again, it's only you in the glass, holding the camcorder, very pale.
-> parlour

=== kitchen ===
# scene: hollis_kitchen
# mood: dark
# music: drone
The kitchen is the only room in the house where someone has recently been alive. There's a camping lantern on the table, dead, and an energy-drink can, and Theo's camera bag slumped against the table leg like a dog waiting for its owner.
The rest belongs to 1974: a gas range, a calendar stopped at October, a row of canisters labelled FLOUR SUGAR TEA SALT. The back door is boarded from the inside. Beside the pantry is a narrow door with a hook-and-eye latch fastened on the outside, at an adult's height.
A door you lock from the outside. A door for keeping something in.
* [Search Theo's camera bag] -> kitchen_bag
* [Take the salt canister] -> kitchen_salt
* [Take a knife from the block] -> kitchen_knife
+ [Unhook the latch and go down to the cellar] -> cellar_stairs
+ [Back to the foyer] -> foyer

= kitchen_bag
~ tape_theo = true
~ battery = MIN(battery + 30, 100)
Theo's bag still has his spare battery — you swap it in and the camcorder's meter jumps — plus a granola bar, his cheap headphones, and a MiniDV tape labelled in Sharpie: NIGHT 1 — DO NOT TAPE OVER.
The tape is half-used. Whatever he recorded in here, it's on this.
* [Watch it now on the camcorder screen] -> kitchen_tape
* [Save it. Battery matters.] -> kitchen

= kitchen_tape
~ watched_tape = true
~ drain(15)
# sfx: static
The little flip-out screen shows Theo in this kitchen, by lantern light, whispering.
"Okay. She's real. Chat, she's real. She talked to me in the nursery. She's not — she isn't scary, she's just a kid. She keeps asking if I'm going to leave like the others." He rubs his face. "The others. I don't know what that means."
A jump cut. Theo, closer to the lens, eyes red. "She told me what happened. Her dad locked her in the cellar for breaking her mom's music box. On Halloween. Nobody came down. Nobody said sorry. She waited all night for someone to say sorry." His voice cracks. "I think that's what this whole house is. Waiting for one person to say sorry."
Another cut. The image is shaking now. Theo is running. Something behind him has no face the light can find.
"If anyone finds this — the seventh room. It's under the—"
The tape ends.
# achievement: film_student ; Film Student ; Watched Theo's tape.
~ scare(1)
-> check -> kitchen

= kitchen_salt
~ salt = true
The SALT canister is still half full, hard as rock. You chip it loose with a spoon and pour it into a sandwich bag. Every ghost story you've ever heard says salt does something. You don't know what. You hope it does something.
-> kitchen

= kitchen_knife
~ knife = true
~ louder(1)
You slide the longest knife out of the block. The blade is spotted with rust but the edge is still mean.
As soon as it's in your hand, the kitchen feels different. Watchful. A door somewhere upstairs closes, carefully, the way a parent closes a door on a room they no longer trust.
-> kitchen
