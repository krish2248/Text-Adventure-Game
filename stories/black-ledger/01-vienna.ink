# title: Black Ledger
# genre: Spy Noir
# skin: noir
# blurb: Vienna, 1987. Your best asset has a list of every Western official on the Soviet payroll. One of the names is in your own station. She'll only hand it to you — and someone is making sure you never get the chance.
# palette: #0a0a0a,#3a3a3a,#e8e2d0
# hud: heat:Heat:10, trust:Katalin's trust:10, intel:Evidence:6
# items: pistol:Pistol, microfilm:Microfilm, ledger:The Black Ledger, passport:Clean passport, ticket:Night train ticket

VAR heat = 2
VAR trust = 4
VAR intel = 0
VAR pistol = false
VAR microfilm = false
VAR ledger = false
VAR passport = false
VAR ticket = false
VAR suspect_booth = false
VAR told_booth = false
VAR lost_tail = false
VAR drew_gun = false
VAR knows_sugar = false
VAR felix_ally = false
VAR shot_fired = false

-> cafe

=== function hotter(n) ===
~ heat = MAX(MIN(heat + n, 10), 0)

=== function closer(n) ===
~ trust = MAX(MIN(trust + n, 10), 0)

=== function evidence(n) ===
~ intel = MIN(intel + n, 6)

=== heatcheck ===
{heat >= 10: -> burned}
->->

=== cafe ===
# chapter: 1 ; The Café Landtmann
# scene: vienna_cafe_interior
# mood: noir
# music: city
It's raining the way it only rains in Vienna in November: politely, endlessly, as if the city has filed a formal complaint with the sky.
You're in a booth at the back of the Café Landtmann with a coffee you haven't touched and a copy of Die Presse folded to the crossword, which is the signal. Nine minutes past four. Katalin Varga is never late. Katalin Varga is now nine minutes late.
For two years she's been the best thing you have: a cipher clerk at the Hungarian embassy with a dead husband, a sick mother in Pécs, and a quiet, unforgiving hatred of the men who run her country. Codename ORCHID. Last Tuesday she put a chalk mark on a lamppost in the Ninth District that meant one thing. I have it. The ledger. Every Westerner the KGB pays in Vienna, written down in a careful Hungarian hand.
Every Westerner, she said at your last meeting, and she looked at you strangely, as if she were sorry for you. Including some of yours.
At the bar, a man in a grey overcoat has been reading the same page of his newspaper for twenty minutes.
* [Study the man at the bar] -> cafe_watcher
* [Check the coat-check for a message] -> cafe_coat
* [Stay put. You don't break a meeting for nine minutes.] -> cafe_wait

= cafe_watcher
~ evidence(0)
Fifties. Good shoes, bad coat — Western shoes, Eastern coat, as if he got dressed in two countries. His reflection in the bar mirror is watching your reflection.
When he turns the page at last, you see the inside of his wrist: a pale band of skin where a watch used to be. Somebody took it off so it wouldn't catch the light. A professional.
He knows you've made him. He folds the paper, leaves a coin, and walks out into the rain without looking back. He wants you to know he was here.
~ hotter(1)
-> cafe_wait

= cafe_coat
The coat-check girl is nineteen and bored. When you give her your ticket she hands you your raincoat, and in the pocket there's something that wasn't there when you came in: a sugar packet from a café you've never visited. Café Sperl, Gumpendorfer Straße.
On the back, in pencil, in Katalin's careful hand: 2 — not here — watched.
Two sugars. Katalin takes her coffee with two sugars and pretends it's one. You'd noticed. You never said.
~ knows_sugar = true
~ closer(1)
-> cafe_wait

= cafe_wait
At sixteen minutes past, a waiter comes to your booth with a fresh coffee you didn't order.
"From the lady," he says, and nods at the window.
Through the rain-streaked glass, across the Ring, under the black umbrellas at the tram stop, you see her for one second: Katalin, in her green headscarf, looking right at you. She shakes her head, once, tiny. Then the D tram slides between you, and when it pulls away, the stop is empty.
Under the saucer of the coffee she sent there's a tram ticket. Line 5. Tomorrow's date. Punched once.
* [Follow her now, while the trail is warm] -> follow_tram
* [Go back to the embassy and report to your station chief] -> station
* [Go to Café Sperl first — if that's where she meant] -> sperl

=== follow_tram ===
# scene: vienna_street_rain
# mood: rain
# music: rain
~ hotter(2)
You leave money on the table and you're out into the rain before the waiter has turned around.
The Ring is a river of umbrellas. You thread through them, collar up, counting tram stops in your head, and on the far side of Universitätsstraße you catch a flash of green headscarf turning down a side street. You follow.
You also hear, behind you, footsteps that match yours too exactly. When you stop, they stop. When you cross, they cross.
* [Duck into a church and come out the side door] -> tram_church
* [Turn and confront whoever is following you] -> tram_confront
* [Keep going. Katalin matters more than a tail.] -> tram_press

= tram_church
~ lost_tail = true
~ hotter(-1)
The Votivkirche swallows you: incense, cold stone, an old woman praying the rosary in a voice like dry leaves. You light a candle, kneel for a count of thirty, and slip out through the sacristy door into an alley that smells of wet cardboard.
The footsteps don't follow. You wait under an arch for ten minutes, watching the alley mouth. Nobody comes. # achievement: tradecraft ; Tradecraft ; Shook a tail without breaking a sweat.
But you've lost Katalin too. The side street is empty. All that's left of her is the tram ticket in your pocket, Line 5, tomorrow, and the feeling that she has planned this more carefully than you have.
-> station

= tram_confront
~ hotter(2)
You turn on your heel. The man behind you almost walks into you: young, American, crew cut, a raincoat that came from the same PX as yours.
"Jesus," he says. "Sorry. Sorry, sir. Mr. Booth said to keep an eye on you. For your own safety."
Your own station is following you.
"Did he say why?"
The kid has the decency to look embarrassed. "He said you had a meet with ORCHID and it might be compromised. That's all I know, I swear." He glances over his shoulder. "Please don't tell him I told you."
~ suspect_booth = true
~ evidence(1)
Your station chief put a tail on you for a meeting he isn't supposed to know the details of. You file that away somewhere cold.
-> station

= tram_press
~ closer(-1)
You keep going. The green headscarf turns a corner. You turn the corner. The street is a dead end: bins, a bricked-up door, rain pouring off a gutter.
The headscarf is lying on the cobbles in a puddle.
Behind you, the footsteps stop at the mouth of the alley. Then they walk away, unhurried, satisfied. Whoever it was wanted to see where you'd lead them. You led them here.
You pick up the scarf. Katalin's. Tucked into the hem, a note: You were followed. Do not come to me again. I will come to you.
-> station

=== sperl ===
# scene: vienna_cafe_sperl
# mood: noir
# music: city
Café Sperl is all billiard tables and tired velvet and old men who have been arguing about the same chess game since the Anschluss.
You order a coffee. Two sugars. The waiter, a stooped man with a moustache like a nicotine stain, looks at you for a long moment.
"Two," he says. "Not one?"
"Two. And don't tell anyone."
{knows_sugar: He smiles, very slightly. That was the right answer.}
He comes back with your coffee and a newspaper you didn't ask for. Folded inside the sports pages is a photograph: Katalin, younger, on a beach somewhere, laughing, a man's arm around her. On the back: Felix knows where. Trust him. Not your people.
Not your people.
"Felix?" you ask the waiter.
"I am Felix," says the waiter, wiping a glass. "Katalin is my niece. She says you are the only one of them who ever asked about her mother." He sets the glass down. "She is at my flat. She is frightened. Someone in your embassy has been asking about her — by her real name."
~ felix_ally = true
~ closer(2)
~ evidence(1)
~ suspect_booth = true
* [Ask Felix to take you to her now] -> felix_flat
* [Go to the station first — you need backup and a plan] -> station
