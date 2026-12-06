# title: The Ember Crown
# genre: Fantasy
# skin: parchment
# blurb: The last dragon of Eldoria is burning the south, and the King has promised his crown to whoever kills it. You are not a knight. You are the royal archivist — and you have just found the page someone tore out of history.
# palette: #2b1d10,#a67b46,#e0a050
# hud: honor:Honour:10, favor:Maldrin's favour:10, kinship:The dragon's regard:10
# items: ember:The Ember, page:The torn page, sword:Starforged sword, seal:Royal seal, herbs:Myrr-root, lantern:Archive lantern

VAR honor = 5
VAR favor = 3
VAR kinship = 0
VAR ember = false
VAR page = false
VAR sword = false
VAR seal = false
VAR herbs = false
VAR lantern = true
VAR ysolde_ally = false
VAR aldric_rival = true
VAR told_king = false
VAR spoke_draconic = false
VAR fae_offer = false
VAR maldrin_truth = false

-> archive

=== function gain(ref x, n) ===
~ x = MAX(MIN(x + n, 10), 0)

=== archive ===
# chapter: 1 ; The Archive
# scene: royal_library_archive
# mood: calm
# music: silence
The Royal Archive of Eldoria lies under the palace like a root under a tree: six levels of stone shelves going down into the dark, smelling of vellum and lamp oil and the particular dust that only comes from very old ideas.
You have worked here eleven years. You know where the tax rolls of King Aldous the Fat are kept, and the love letters of Queen Merewen, and the recipe for the lost blue dye of Corvel. Nobody has asked you for anything in four months. Then, this morning, the dragon came.
Vharrow. The last of them. Asleep under the Cinder Mountains for three hundred years, they said; a story for frightening children. At dawn it came over the southern plains like a second sunrise, and the wheat of the Long Fields went up in a line of fire forty miles wide.
At noon, King Corwen the Second proclaimed from the palace steps that whoever slays the dragon shall wear the Ember Crown. His own crown. The red-gold circlet with the dark stone at its brow that has sat on the head of every King of Eldoria since the founding.
By evening, every knight in the city was sharpening a sword. And you were down here, on the sixth level, with a lantern, looking for anything at all about dragons.
You've found something. You aren't sure you wanted to.
* [Read the chronicle you found] -> chronicle
* [Look at the stub where a page was torn out] -> torn_stub

= chronicle
The Founding Chronicle, written by the first King's own scribe. Most of it is the usual: battles, marriages, a list of tributes from conquered valleys.
But in the chapter on the founding of the city, there's a passage you've never seen quoted anywhere:
And the King went up into the Cinder Mountains, to the place where the Mother of Fire kept her egg, and while she slept he took from the nest the Heart of the Egg, which burned and did not burn, and he set it in his crown. And so long as the Heart is held, the land shall be green and the fire shall sleep. And the King was wise, and the Mother did not wake.
The Heart of the Egg. Set in his crown.
-> archive_choice

= torn_stub
Between the chronicle's chapter on the founding and the chapter on the first King's wars, a page has been cut out with a very sharp blade, close to the binding. Recently: the cut edges are pale, not brown with age.
Someone else was down here, looking for the same thing. Someone who didn't want it found.
Beneath the stub, caught in the binding, is a single thread of dark blue silk, like the lining of an expensive cloak.
-> archive_choice

= archive_choice
* {not chronicle} [Read the chronicle] -> chronicle
* {not torn_stub} [Examine the torn stub] -> torn_stub
* [Search the sixth level for the missing page] -> find_page
+ {chronicle} [Take what you know to the King] -> king_audience
+ {chronicle} [Take it to Princess Ysolde — she reads; she'll listen] -> ysolde

= find_page
~ page = true
~ gain(honor, 1)
It takes you until the bells ring midnight. Whoever cut the page out didn't take it far: they hid it, as people always do in archives, in the last place anyone would look — inside the ledger of grain prices for the year 412, which no living person has opened since 413.
The torn page is in the same hand as the chronicle. It finishes the passage.
But the Mother did wake, in the end, and came to the city, and the King went out to her with the crown upon his head, and said: I will give you back your child's heart when my line has no more need of it. And the Mother, who was very old, believed him, and went back to her mountain to wait. And she waited. And so long as the Heart is held, she waits.
The dragon isn't attacking the kingdom. The dragon has come for her child. After three hundred years, she has run out of waiting.
# achievement: archivist ; The Archivist ; Found the page someone wanted lost.
-> archive_choice

=== king_audience ===
# scene: palace_throne_room
# mood: calm
# music: silence
The throne room is full of knights at midnight: armour gleaming, oaths flying, everybody talking about the crown. King Corwen sits in the middle of it, grey and haggard, the Ember Crown on his head. The dark stone at its brow catches the torchlight and holds it, the way a coal holds heat.
A chamberlain tries to stop you. You go around him.
"Majesty. The dragon. I've found something in the Founding Chronicle—"
The room goes quiet. At the King's elbow stands a tall man in a cloak lined with dark blue silk: Lord Varric, the Chancellor, the King's oldest friend.
{page: You think of the blue thread caught in the binding.}
"Majesty," says Varric smoothly, "the archivist is overwrought. These old chronicles are full of fables."
* [Show the King everything — the chronicle, and the torn page if you have it] -> king_tell
* ["Forgive me, Majesty. It was a fable." — and withdraw] -> king_withdraw
* [Look straight at Varric: "Someone cut a page from the chronicle. Recently."] -> king_accuse

= king_tell
~ told_king = true
The King reads. His hand, holding the chronicle, starts to shake.
{page: When he reaches the torn page, he puts his other hand up to the crown on his head, as if it has suddenly become very heavy.}
"My father knew," he whispers. "On his deathbed he said — the crown is a promise, Corwen. I thought he meant duty." He looks at you with something like hatred and something like relief. "If I give it back, the Long Fields die. The land is green because of this stone. Everyone in this room would starve within a generation."
"Your Majesty doesn't know that," you say. "The chronicle only says—"
"Enough." Varric steps forward. "Guards. The archivist has been at the wine." But the King lifts his hand.
"No," he says slowly. "No. Let the archivist go south with the knights. Let them see the dragon with their own eyes." He takes off his signet. "With my seal. Speak with my voice if you must. Come back and tell me what is true."
~ seal = true
~ gain(honor, 2)
-> road_south

= king_withdraw
~ gain(honor, -2)
You bow, and back away, and the room starts talking again as if you'd never been there.
Varric watches you go. At the door he catches your arm, his grip like iron, and says pleasantly, in your ear: "Fables are very dangerous things in wartime, archivist. People have been hanged for less. Go home."
-> ysolde

= king_accuse
~ gain(honor, 1)
Varric's face doesn't change. That's what gives him away: a man accused of nothing in particular would at least look surprised.
"I'm sure I don't know what the archivist means," he says. "Majesty, this is plainly—"
"Plainly what, Varric?" says a voice from the gallery. Princess Ysolde, the King's daughter, nineteen and fierce and bored with being ignored, leans over the rail. "I'd like to hear the archivist. I've read the Founding Chronicle. There used to be a page about the Mother of Fire. I remember it from when I was twelve." She looks at Varric. "It's gone now. Isn't that odd?"
~ ysolde_ally = true
The King looks from his daughter to his Chancellor, and something old and tired comes into his face.
"Go south," he says to you. "Both of you, if Ysolde insists, and she will. Find out the truth of it before the knights do something that cannot be undone."
~ seal = true
-> road_south

=== ysolde ===
# scene: palace_library_tower
# mood: calm
# music: silence
Princess Ysolde's rooms are in the north tower, and they're full of books: stacked on chairs, on the floor, on the windowsill, one propping open the door. She's nineteen and the King's only child and has spent most of her life being told to stop reading and start being decorative.
She reads the chronicle by candlelight in silence. {page: Then the torn page. Then she reads them both again.}
"I knew it," she says at last, very quietly. "When I was twelve, I found the founding story with the Mother of Fire in it. When I went back to show my father, the page was gone. Varric told me I'd dreamed it." Her jaw tightens. "I didn't dream it."
She stands up and takes a riding cloak from a hook.
"Every knight in the city is riding south at dawn to kill a mother who wants her child back," she says. "We're going with them. Somebody has to talk before somebody swings."
~ ysolde_ally = true
~ gain(honor, 1)
-> road_south
