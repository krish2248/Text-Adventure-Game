=== road_south ===
# chapter: 2 ; The Road South
# scene: eldoria_road_dawn
# mood: dawn
# music: wind
Two hundred knights ride out of the south gate at dawn, banners snapping, and behind them, on a borrowed mare that hates you, rides the royal archivist{ysolde_ally:, beside a princess in a plain grey cloak who has told the captain of the guard that if he sends her home she will simply follow on foot}.
At the head of the column rides Sir Aldric of Harrowmere: tall, golden, famous, a man who has killed two wyverns and a bear and has a song about each of them. He has already told everyone in earshot what he will do with the crown.
On the second day you reach the edge of the burned lands.
The Long Fields are black from horizon to horizon. Not scorched — consumed, the soil itself baked into something like pottery. The air tastes of ash. And in the middle of the black, untouched, impossibly, there's a single village: Hollin's Ford, every roof whole, every field around it green.
-> hollins_ford

=== hollins_ford ===
# scene: hollins_ford_village
# mood: embers
# music: fire
The people of Hollin's Ford stand at their gates and watch the knights come in. They don't cheer.
An old woman with a face like a walnut comes out to meet you, and she looks past Sir Aldric and his shining armour, straight at you, as if she can smell the archive on you.
"You're the one who reads," she says. "Good. Come and see."
In the village square, on the well-cover, someone has laid offerings: a loaf of bread, a jug of milk, a clutch of eggs, a child's wooden toy. And burned into the cobbles around the well, in a ring, are marks — great curved gouges, like the tracks of something enormous that walked carefully around the square three times and then left without touching a single roof.
"She came at dawn," the old woman says. "She burned every field from the river to the hills. But she stopped here. She looked at the children at the well and she stopped." She spits. "The knights will tell you she's a monster. Monsters don't stop."
* [Ask the old woman what she knows about the Mother of Fire] -> ford_lore
* [Help the villagers douse the smouldering hedgerows] -> ford_help
* [Find Sir Aldric and tell him about the offerings] -> ford_aldric
* [You haven't eaten since the palace. Take the bread from the well.] -> ford_bread

= ford_lore
~ gain(kinship, 1)
"My grandmother's grandmother told it," the old woman says, settling onto the well-cover. "The Mother of Fire made the Long Fields. Ploughed them with her claws and warmed them with her breath and laid her egg in the mountain to keep the land green forever. Then the first King came and took the egg's heart, and the land's been green on borrowed fire ever since."
She looks south, at the black.
"Borrowed fire has to be paid back," she says. "Sooner or later. We always leave bread for her at the well. Just in case. Seems we were right to."
-> ford_after

= ford_help
~ gain(honor, 2)
You spend the afternoon with a leather bucket in a line of villagers, passing water hand to hand to beat out the fires creeping along the hedgerows. Your hands blister. Your eyebrows singe. Nobody in a suit of armour joins in.
At dusk, a boy of about ten sits next to you on the well-cover and offers you half an apple.
"You're not a knight," he says.
"No."
"Good," he says. "The knights are going to make her angry."
-> ford_after

= ford_aldric
~ aldric_rival = false
Sir Aldric is polishing his sword outside the inn. He listens to you with exaggerated patience, the way famous men listen to people they've decided aren't important.
"Offerings," he says. "Superstition. The beast spared this village because it was full when it got here. Wolves don't eat every sheep."
"Wolves don't walk around a well three times, either."
He stops polishing. For a moment something crosses his face — doubt, maybe, or memory. "My grandmother used to leave milk out," he says, quietly, as if he's surprised to remember it. "For the fire. I thought it was for cats." He shakes it off. "Doesn't matter. The King has offered the crown. I mean to have it." But he looks south, at the black, for a long moment before he goes back to his sword.
-> ford_after

= ford_bread
~ gain(honor, -3)
~ gain(kinship, -1)
You tear the loaf in half and eat it standing at the well. It's good bread: dark, sour, still faintly warm.
Nobody says anything. The old woman watches you chew. The boy with the apple looks at you and then looks away, the way children look away from adults who've disappointed them.
"She'll know," the old woman says at last, not unkindly. "She always knows who took from the well."
-> ford_after

= ford_after
The column camps at the edge of Hollin's Ford that night. Ahead, the road splits. The knights' road goes straight south across the burned plain toward the Cinder Mountains: two days, open ground, nowhere to hide if the sky catches fire.
The other road bends east, into the dark eaves of the Forest of Myrr, where they say Maldrin the wizard keeps a tower — Maldrin, who is older than anyone can remember, who is said to know the dragon's tongue.
{ysolde_ally: "Maldrin," Ysolde says. "My great-grandmother's diaries mention him. She called him the dragon's watchman."}
* [Take the forest road to find Maldrin] -> myrr_forest
* [Ride on with the knights across the plain] -> plain_crossing

=== plain_crossing ===
# scene: burned_plains
# mood: ash
# music: wind
~ aldric_rival = true
The burned plain is the worst place you have ever been. Black to the edge of the world. The horses hate it; the ash comes up in clouds around their hooves and gets into everything, your teeth, your eyes, your bread.
On the second afternoon the sky behind the Cinder Mountains turns orange, and then a shape comes out of it: vast, dark, wings like storm clouds, unhurried. It circles the column once, so high it's only a silhouette. Two hundred knights draw two hundred swords.
It doesn't come down. It looks at you — all of you — and then it turns back toward the mountains, slowly, like someone walking away from an argument they know they'll win.
"Coward," Sir Aldric shouts at the sky, and the knights cheer. You don't cheer. You saw the way it looked down. It was counting.
-> mountain_foot

=== myrr_forest ===
# scene: myrr_haunted_forest
# mood: fog
# music: night
The Forest of Myrr is old in the way that makes your skin prickle. The trees are enormous, grey-barked, hung with moss like the beards of sleeping giants. Nothing grows under them. Nothing sings in them. Pale lights drift between the trunks at the edge of sight — will-o'-the-wisps, or something that wears their shape.
{ysolde_ally: Ysolde rides close beside you. Neither of you speaks above a whisper.}
At a stream, the path forks around a ring of white stones. In the ring, a cluster of black-stemmed plants with red berries — Myrr-root, the old herbals call it; used in rituals of binding and unbinding, and in poisons.
And beyond the stones, a pale light that isn't drifting. It's waiting.
* [Gather the Myrr-root] -> myrr_herbs
* [Speak to the waiting light] -> myrr_fae
* [Ride on quickly, eyes on the path] -> maldrin_tower

= myrr_herbs
~ herbs = true
You kneel at the edge of the ring and cut the roots with your archive knife, carefully, wrapping them in a handkerchief. The forest goes silent around you, attentive, like a room when someone picks up something that isn't theirs.
When you stand up, every wisp in the forest has stopped moving.
"Ask next time," says a voice behind you, amused, and when you turn there's nothing there.
-> myrr_forest

= myrr_fae
~ fae_offer = true
The light takes a shape when you speak to it: a woman, tall, in a gown that looks like moth wings and autumn, with eyes like a cat's in lamplight. She smiles with too many teeth.
"An archivist," she says, delighted. "We so rarely get archivists. All those words in your head, like honey in a comb." She tilts her head. "The fire-mother is going to burn your little kingdom down, little reader. Every page in your precious archive. Come with me instead. My court has a library that has never burned. You could read forever. You'd never grow old."
* [Accept the Fae Queen's offer] -> ending_fae
* [Refuse politely, and ask her the way to Maldrin's tower] -> myrr_refuse

= myrr_refuse
~ gain(favor, 1)
She pouts, magnificently. "Polite," she says. "How disappointing." But she lifts one long finger and points, and a path you hadn't seen opens between the trees like a parting in hair. "The watchman's tower is that way. Tell him the Queen of Myrr says he still owes her a song."
She fades. The offer lingers in the air a long time after, like perfume.
-> maldrin_tower

=== maldrin_tower ===
# chapter: 3 ; The Watchman
# scene: maldrin_tower_interior
# mood: embers
# music: fire
Maldrin's tower is a stump of black stone on a hill above the forest, with a single window at the top glowing orange. The door opens before you knock.
Inside, every wall is covered with drawings of dragons: charcoal, ink, red chalk. Dragons sleeping, dragons flying, a dragon curled around an egg. And in the middle of it all, by a fire that burns without wood, sits an old man with eyes the exact colour of the flames.
"The archivist," says Maldrin. "Finally. I've been waiting three hundred years for somebody to read the right page."
{myrr_forest.myrr_refuse: "The Queen of Myrr says you still owe her a song."}
{myrr_forest.myrr_refuse: He laughs, a sound like a log settling. "She would. Tell her I'm still composing it."}
He looks at you for a long moment.
"You know what's in the crown," he says. "Good. Then I'll offer you what I've offered every hero who climbed this hill. You may have one thing." He gestures at a sword leaning by the hearth: a blade of dark metal flecked with points of light, like a night sky caught in steel. "The Starforged blade. The only sword that can pierce a dragon's heart." Then he taps his own temple. "Or the old tongue. The language of fire. Enough of it to say one true thing to her, and be understood."
* [Take the sword] -> tower_sword
* [Learn the tongue] -> tower_tongue
* ["Who are you really, Maldrin?"] -> tower_truth

= tower_sword
~ sword = true
~ gain(favor, -2)
He hands it to you without a word. The sword is lighter than it looks and colder than it should be, and it hums very faintly in your hand, like a struck glass.
"It wants to be used," Maldrin says. "They always do. Be careful it doesn't use you."
His voice is flat. He doesn't look at you again.
-> tower_leave

= tower_tongue
~ spoke_draconic = true
~ gain(favor, 2)
~ gain(kinship, 2)
He puts two warm fingers on your forehead, and the world goes orange.
It isn't learning. It's remembering something you never knew: words like heat shimmer, like coals shifting in a grate, like the creak of a mountain cooling at night. You understand, suddenly, that dragons don't speak to be heard. They speak to be felt.
When you open your eyes you're on the floor and your mouth tastes of smoke.
"One true thing," Maldrin says. "That's all she'll listen to. Make it count."
-> tower_leave

= tower_truth
~ maldrin_truth = true
~ gain(favor, 2)
Maldrin is quiet for a long time. The fire without wood crackles.
"I was the first," he says at last. "Her first. Hatched under the mountain in the age before kings. I put on this shape to walk among you, to watch over my sister's heart while it sat in your crown, to make sure no fool of a king ever cracked it." His flame-coloured eyes are wet. "The egg in the mountain is my sister. Three hundred years she's been sleeping without a heart. My mother has waited, because a king made a promise, and dragons keep promises, and we foolishly assumed you would too."
He spreads his old hands.
"I can't take it back myself. It was given by a king. It must be returned by a king — or by a king's blood." {ysolde_ally: He looks at Ysolde. She looks back at him, white-faced, and slowly nods.}
# achievement: watchman ; The Watchman ; Learned who Maldrin really is.
* [Take the sword after all] -> tower_sword
* [Learn the tongue] -> tower_tongue

= tower_leave
As you leave, Maldrin calls after you.
"One more thing, archivist. Your Chancellor came here, a month ago. Lord Varric. He didn't want a sword or a word. He wanted to know if the Heart in the crown could command my mother, the way a bridle commands a horse." His eyes flash. "I told him no. I don't think he believed me. I think he's gone to find out."
-> mountain_foot
