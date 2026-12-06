=== mountain_foot ===
# chapter: 4 ; The Mountain
# scene: cinder_mountains_foot
# mood: embers
# music: wind
The Cinder Mountains rise out of the black plain like broken teeth, smoking gently at their peaks. The knights make camp at the foot of the tallest, Mount Vharrow, where an old road climbs toward a cave mouth the size of a cathedral door.
That night, a rider comes in from the north on a lathered horse, wearing a cloak lined with dark blue silk.
Lord Varric. And on his head — not on a cushion, not in a box, but on his head — the Ember Crown.
"The King has fallen ill," he announces to the camp. "Gravely ill. He has entrusted the crown to me, as Chancellor, to carry to the dragon." He smiles. "And with it, I shall end this."
{ysolde_ally: Ysolde goes white. "My father would never," she says. "Never." Varric only bows to her, very slightly, the way a man bows to something he's about to step over.}
{seal: You have the King's own seal on your finger. The King, who sent you south to find the truth. Who is now, suddenly, gravely ill.}
* {seal} [Hold up the King's seal and demand Varric surrender the crown] -> varric_seal
* [Follow Varric secretly when he climbs the mountain] -> varric_follow
* [Find Sir Aldric and tell him everything] -> varric_aldric

= varric_seal
~ gain(honor, 1)
The camp goes silent. Two hundred knights look from the seal on your finger to the crown on Varric's head.
"The King's seal," Varric says softly. "Stolen, no doubt." Then, louder: "Seize the archivist for treason."
{honor >= 6: Nobody moves. Then, slowly, Sir Aldric steps between you and Varric's guards, his hand on his sword. "I've ridden with the archivist for a week," he says. "I've watched them carry water at Hollin's Ford while I polished my blade. I'll hear them out."}
{honor >= 6: -> varric_flee}
{honor < 6: -> ending_treason}

= varric_flee
Varric looks at the ring of knights, at Aldric's hand on his sword, at you. Then he laughs, short and ugly, and wheels his horse, and spurs it up the mountain road toward the cave, the crown glinting in the torchlight.
"After him," says Aldric. "Archivist — you're with me."
-> dragons_hall

= varric_follow
At midnight Varric slips out of camp alone, crown on his head, and climbs the mountain road on foot. You follow at a distance{ysolde_ally:, Ysolde at your shoulder}, keeping to the shadows of the rocks.
Near the top, he stops and takes a small velvet bag from his cloak. Inside is a vial of something dark, and a long silver needle. He kneels at a flat stone and begins to scratch a circle in the rock, muttering.
{herbs: You smell it on the wind: Myrr-root. A binding. He's going to use the Heart to bind her.}
{not herbs: You don't know what he's doing. But you know it isn't anything a sick King would have asked of him.}
-> dragons_hall

= varric_aldric
~ aldric_rival = false
~ gain(honor, 1)
Sir Aldric listens in his tent by candlelight, sharpening nothing for once. When you finish, he's quiet for a long time.
"My grandmother," he says finally, "used to leave milk out. For the fire." He looks up. "I wanted that crown more than anything in my life, archivist. I wanted the song." He stands and buckles on his sword. "But I'm not going to murder a mother for it. Come on. Varric left an hour ago. He's going up alone."
-> dragons_hall

=== dragons_hall ===
# scene: dragon_cave_hall
# mood: embers
# music: drone
The cave at the top of Mount Vharrow is not a cave. It's a hall, carved by claws over centuries, its walls glassy black where fire has polished them, its ceiling lost in smoke. At the far end, on a bed of hoarded gold and bones and the shells of ancient eggs, lies a single egg the size of a cart, dull grey, cold.
And curled around it, so vast that you mistake her for part of the mountain until she breathes, is the Mother of Fire.
Vharrow opens one eye. It's the size of a cartwheel, gold, slit-pupilled, and it looks at you with three hundred years of waiting in it.
Lord Varric stands in the middle of the hall in his circle of scratched runes, the Ember Crown on his head, the dark stone at its brow glowing red now, beating like a heart.
"Bow," he says to the dragon. "BOW. I hold your child's heart. I command you."
The dragon doesn't bow. But she doesn't burn him, either. She can't — not while he holds the Heart. She lowers her great head, slowly, as if pushed by an invisible hand, and smoke curls from her nostrils, and in her eye there is something worse than rage. It's despair.
{sword: The Starforged sword is humming in your hand, loud now, eager.}
{spoke_draconic: You can feel her. Not words — heat, grief, three hundred years of waiting.}
-> hall_choice

= hall_choice
* {sword} [Strike at the dragon while she's bound] -> ending_dragonslayer
* {sword} [Strike the crown from Varric's head with the blade] -> hall_strike_crown
* {spoke_draconic} [Speak to her in the old tongue] -> hall_speak
* [Rush Varric and tear the crown off him] -> hall_rush
* [Kneel beside Varric — help him finish the binding] -> ending_dragonlord

= hall_strike_crown
~ gain(honor, 1)
The Starforged blade sings as it swings. It catches the circlet at Varric's brow and sends the Ember Crown spinning across the hall, ringing on the stone like a bell.
Varric screams and dives after it.
-> hall_crown_free

= hall_rush
You hit Varric low, the way boys used to tackle you in the archive yard when you were small, and you both go down on the stone. He's stronger than he looks and he gets his hands around your throat. {aldric_rival: The knights are a long way behind. Nobody is coming.} {not aldric_rival: Then a gauntleted hand closes on his collar and hauls him off you: Aldric.}
The crown rolls free across the hall.
{aldric_rival and honor < 5: -> ending_ash}
-> hall_crown_free

= hall_speak
~ gain(kinship, 3)
You open your mouth and what comes out isn't words. It's warmth. It's the smell of an archive in winter, of old pages, of a lamp burning late. It's one true thing.
I am sorry we kept her. We should have given her back.
The Mother of Fire lifts her head, slowly, against the binding. Her great gold eye fixes on you. And then you feel her answer — not in words, but in heat, like sun on your face after a long winter. Grief. Recognition. A question.
Varric is shouting. The binding circle is flickering. The dragon's attention on you is breaking his hold.
-> hall_crown_free

=== hall_crown_free ===
The binding breaks.
You feel it go like the snap of a bowstring: the runes in the stone go dark, the red light in the crown gutters, and the Mother of Fire rises to her full height, wings unfolding until they brush both walls of the hall, and the heat that comes off her is like opening the door of a furnace.
The Ember Crown lies on the stone between you and Varric and the dragon.
{ysolde_ally: Ysolde is there. She must have run the whole way up. She's looking at the crown, and at the cold grey egg, and at the dragon, and you see her understand.}
* {ysolde_ally} [Give the crown to Ysolde. It's hers to give back.] -> ending_return
* [Pick up the crown and give the Heart back yourself] -> return_yourself
* [Pick up the crown and run] -> ending_wraith

= return_yourself
You pick up the crown. It's warm, almost hot, and the stone at its brow beats against your palm like something alive.
You walk toward the egg. The dragon watches you come.
{maldrin_truth: Maldrin said: it was given by a king. It must be returned by a king, or a king's blood.}
You prise the dark stone from its setting with your archive knife and hold it out over the egg. Nothing happens. It stays in your hand, warm, stubborn, belonging to someone else.
The Mother of Fire lowers her head until her eye is level with you. She's waiting, the way she's waited for three hundred years. And you realise you can't do this. It isn't yours to give.
{seal and kinship >= 1: -> return_by_seal}
{ysolde_ally: -> ending_return}
-> ending_lean_years

= return_by_seal
Then you remember the ring on your finger. The King's seal. Speak with my voice if you must, he said.
You press the seal against the stone, the way you'd seal a letter in the archive, and you say, aloud, in his name: "The King of Eldoria returns what was taken."
The stone goes soft as wax in your hand, and slides out of your fingers, and sinks into the egg like a coal into snow.
-> ending_return

=== ending_return ===
# scene: dragon_cave_hall
# mood: dawn
# music: silence
# sfx: chime
{ysolde_ally and not hall_crown_free.return_yourself: Ysolde picks up the crown. She prises the stone free with her own fingers, burning them, not letting go, and walks to the egg, and kneels. "I'm King Corwen's daughter," she says, and her voice shakes and then doesn't. "My family took this. I'm sorry. I'm giving it back."}
The Heart sinks into the egg. For a moment, nothing.
Then the egg cracks.
It's a small sound in that enormous hall, like ice on a pond in spring. A second crack. A third. And out of the grey shell, blinking, wet, glowing like a coal in a grate, comes a dragon no bigger than a dog, who looks around at the hall and the knights and the archivist and the princess and opens its mouth and makes a sound like a kettle coming to the boil.
The Mother of Fire lowers her head over her child and closes her eyes.
{kinship >= 3: When she opens them again, she looks at you. And then she breathes — not fire, but warmth, a long golden breath that rolls out of the cave mouth and down the mountain and across the burned plain. And everywhere it passes, the black earth cracks and steams, and green comes up through it: wheat, and clover, and poppies, a whole spring arriving in a single morning. She made the Long Fields once. She can make them again.}
{kinship < 3: She doesn't look at you. She gathers her child and spreads her wings, and the two of them go out of the cave mouth into the dawn and away south, beyond the mountains, beyond the maps. The Long Fields stay black that year. They grow back slowly, the hard way, with ploughs and sweat and years — the way every other land in the world grows.}
Lord Varric is found the next morning at the bottom of the mountain road, alive, babbling, his hair gone white. King Corwen recovers from his mysterious illness within a week of the Chancellor's arrest. {ysolde_ally: Ysolde is crowned the next spring, with a plain circlet of red gold and no stone in it at all.}
They offer you a title. You ask for a bigger archive instead. You write it all down, this time — every word — and you don't let anybody cut out any pages.
# ending: the_return ; The Return ; good
{kinship >= 3: -> green_again ->}
-> END

= green_again
# achievement: green_again ; Green Again ; Watched the Long Fields grow back in a morning.
->->

=== ending_lean_years ===
# scene: dragon_cave_hall
# mood: ash
# music: wind
You stand there with the Heart of the Egg in your hand and no right to give it.
The Mother of Fire watches you for a long time. Then she does something you don't expect. She lowers her great head and breathes, very gently, on the stone in your palm — and the stone cracks, and goes dark, and is only a stone.
She has decided. If it can't come home, it won't be held, either.
She takes her cold egg in her talons and spreads her wings and goes out of the mountain into the grey morning and south, beyond the maps, and doesn't look back.
The Long Fields stay black. The next harvest fails, and the one after. They're called the Lean Years in the chronicles, and you're the one who writes the chronicles, so you write it all down honestly: how a king stole a heart, and how his kingdom paid for it, and how an archivist stood in a dragon's hall with the answer in their hand and couldn't use it.
# ending: lean_years ; The Lean Years ; neutral
-> END

=== ending_dragonslayer ===
# scene: dragon_cave_hall
# mood: blood
# music: drone
# sfx: stinger
She's bound. She can't move. You will think about that for the rest of your life.
The Starforged sword goes in under her breastbone, where the scales are thinnest, exactly the way it was made to. She makes a sound like a mountain breaking. The heat that comes out of her is so vast that every hair on your body crisps. And then she lies down, slowly, around her cold egg, and puts her great head over it, and is still.
They crown you in the spring. There's a song about you. It's a very good song.
The Long Fields stay green for six more years, and then seven, and then, in the eighth year, the grass begins to grey from the roots up, and the wheat comes up thin, and the old women in Hollin's Ford stop leaving bread at the well because there's no bread to leave. The Heart in your crown has gone dull and cold. Whatever it was drawing on, it's gone.
Some nights the sword on your wall hums, very faintly, like a struck glass. It's hungry. It's always hungry now.
# ending: dragonslayer ; Dragonslayer ; bad
-> END

=== ending_dragonlord ===
# scene: dragon_cave_hall
# mood: danger
# music: drone
You kneel. Varric looks at you in astonishment, then laughs, delighted.
{herbs: You give him the Myrr-root. The binding circle flares black.}
{not herbs: You add your will to his. The binding circle flares black.}
The Mother of Fire screams, a sound that will haunt Eldoria in its sleep for a hundred years, and bows her head to the stone.
You and Lord Varric come down the mountain on dragonback, crowned in fire. The kingdom kneels. It has no choice. You conquer the Marches that autumn, and the Isles the next spring. Nobody refuses you anything.
She never speaks. She never fights. She carries you wherever you point. But sometimes, in the long nights, she lays her head beside the cold egg she brought down from the mountain, and her great gold eye looks at you across the courtyard, patient, unblinking.
She is waiting. She's very good at waiting. And no crown lasts forever.
# ending: dragonlord ; Dragonlord ; secret
-> END

=== ending_wraith ===
# scene: cinder_mountains_foot
# mood: ash
# music: wind
You grab the crown and run.
Out of the hall, down the mountain road, past the camp, out onto the black plain. Nobody stops you. Nobody can. The dragon doesn't follow; she can't, not while you hold her child's heart.
{sword: The Starforged sword is still at your hip. It whispers to you as you run. It tells you that you're clever. It tells you that you could be king.}
You never decide, afterward, what you were going to do with it. You only know you can't put it down. You carry it into the hills, and then into the marshes, and then into the long years, growing thinner and greyer and harder to see, until the farmers in the border country start telling stories about a wraith who walks the roads at night with a crown in its hands, looking for someone to give it to.
Nobody ever takes it.
# ending: wraith ; The Wraith of the Border ; bad
-> END

=== ending_ash ===
# scene: dragon_cave_hall
# mood: embers
# music: fire
The crown is rolling across the floor. Varric's hands are on your throat. And the binding — the binding is broken.
The Mother of Fire has been waiting three hundred years. She doesn't wait anymore.
It is very quick, and very bright, and you don't feel very much at all.
Later, when the knights finally reach the top of the mountain, they find the hall empty, the egg gone, and two shapes in the ash on the glassy floor, one still reaching for the other's throat. The Ember Crown lies between them, cracked through, its stone dark.
The Long Fields never grow green again. The chronicles call it the Burning. You don't write those chronicles. Someone else does, and they don't get the details right.
# ending: ash ; Ash ; bad
-> END

=== ending_treason ===
# scene: palace_throne_room
# mood: noir
# music: silence
Nobody steps forward for you.
Two of Varric's guards take your arms. The seal is pulled off your finger, and Varric holds it up to the camp: "Stolen from His Majesty's own hand. We'll see what the King has to say about it — if he recovers."
The King doesn't recover. You're tried in the spring, before a court that Varric chairs, and convicted of treason, and sent to the Black Tower for life.
You spend the years writing. They give you paper, because nobody imagines an archivist could be dangerous with paper. You write the whole story, every word of it, in tiny script on both sides of every sheet, and you hide the pages in the mortar between the stones.
Two hundred years later, a young archivist finds them.
# ending: treason ; The Black Tower ; bad
-> END

=== ending_fae ===
# scene: fae_library
# mood: calm
# music: silence
You take her hand. It's cool and dry, like a leaf.
The forest folds away. The Fae Queen's library is everything she promised: shelves going up into a sky full of slow stars, every book ever written and many that weren't, lamps that never gutter. You read. You read for what feels like a week.
When you finally look up and ask, politely, if you might go home now, the Queen laughs and laughs.
In Eldoria, the war with the dragon ends — one way or another — while you're reading the third volume of a history of the moon. By the time you think to ask again, everyone you knew is dust, and the archive you loved is a ruin with a tree growing through it.
You're not unhappy, exactly. You have all the books in the world. But sometimes you find yourself standing at the edge of the library, where the shelves give out onto mist, listening for the sound of a lamp being lit in a cold room under a palace, where somebody used to need you.
# ending: fae_road ; The Fae Road ; secret
-> END
