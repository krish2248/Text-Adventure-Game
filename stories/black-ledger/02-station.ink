=== station ===
# scene: embassy_station_office
# mood: noir
# music: hum
The station is three rooms on the fourth floor of the American embassy on Boltzmanngasse, behind a door marked AGRICULTURAL ATTACHÉ, which fools nobody, least of all the Austrian cleaning lady who has been reporting to the Austrian security service since 1962.
Harlan Booth is waiting in your office, in your chair, with his feet on your desk. Station chief. Twenty-six years in. Yale, Korea, Berlin, Saigon, a laugh like a car that won't start, and a reputation for never having lost an asset — which, you've lately begun to notice, could mean two very different things.
"ORCHID didn't show," he says. Not a question.
You never told him you had a meeting today.
"How's she holding up?" he goes on, kindly. "Must be scared, a girl like that. Holding something that big. You'd want to bring it straight to me, of course. Something that big, it doesn't stay at your level." He smiles. "What did she give you?"
* [Tell him the truth: she's spooked, and she mentioned the tram ticket] -> station_truth
* [Lie: she never showed, you have nothing] -> station_lie
* ["How did you know I had a meeting?"] -> station_ask

= station_truth
~ told_booth = true
~ closer(-2)
~ hotter(1)
Booth listens, nodding, his eyes half closed like a man listening to music.
"Line 5," he says. "Tomorrow. Good. Good work." He swings his feet off your desk. "I'll put a team on it. You stay clear — if she's blown, you're blown with her. Take a day off. See the Klimts."
He pats your shoulder on the way out. His hand is warm and heavy and stays there a moment too long.
You realise, too late, that you've just told the one man you weren't sure about exactly where she'll be.
-> station_after

= station_lie
~ hotter(1)
Booth studies you for a long, comfortable moment. He's been lied to by professionals. You aren't sure if you're good enough.
"Shame," he says at last. "Well. If she surfaces, you call me first. Not Langley. Not the ambassador. Me." He stands, stretches. "We take care of our own here."
He leaves your door open behind him. On the desk where his feet were, there's a cigarette burn in the blotter that wasn't there this morning. It's shaped, almost, like a question mark.
-> station_after

= station_ask
~ suspect_booth = true
~ evidence(1)
~ hotter(2)
Booth's smile doesn't move, but something behind it does.
"I'm your station chief. I know when my officers take an afternoon off to drink coffee in the First District." He swings his feet down. "Don't make this a thing, kid. You've got a good career. Bring me what she gives you and we'll all sleep fine."
After he leaves you check your desk calendar. Today's page is blank, the way you left it. But the page underneath it, where your pen pressed through yesterday when you wrote Landtmann 4pm and then tore the sheet away and burned it, has been shaded with a soft pencil. The ghost of your handwriting stands out white against the grey.
Somebody wanted very badly to know where you'd be.
-> station_after

= station_after
# scene: embassy_station_office
Night comes down over Vienna the colour of a bruise. You sit in your office with the lights off and the blinds half-open, striping the room.
The facts, as they stand. Katalin has the ledger. Katalin is frightened of your own people. Somebody in this station is asking about her by her real name. Booth wants the ledger brought to him and nobody else.
In the bottom drawer of your desk is a pistol you have never once fired outside a range in Virginia.
* [Take the pistol] -> station_gun
* [Leave it. Guns make things worse.] -> station_nogun

= station_gun
~ pistol = true
You check the magazine, chamber a round, put the safety on. It sits in your coat pocket like a stone you've been asked to carry for someone else.
-> night_choice

= station_nogun
You close the drawer. In this business, the moment you need a gun is usually a moment you're already too late for.
-> night_choice

=== night_choice ===
# scene: vienna_street_night
# mood: rain
# music: rain
{felix_ally: You know where she is: Felix's flat, above a locksmith's in Margareten.}
{not felix_ally: You don't know where she is. You have a tram ticket — Line 5, tomorrow — and a feeling that tomorrow will be too late.}
The rain has thinned to mist. The streetlights wear halos.
+ {felix_ally} [Go to Felix's flat tonight] -> felix_flat
+ {not felix_ally} [Go to Café Sperl — the sugar packet] -> sperl
+ [Wait for tomorrow and ride Line 5 as she asked] -> tram_ride

=== felix_flat ===
# chapter: 2 ; Dead Drops
# scene: felix_flat_interior
# mood: noir
# music: city
Felix's flat smells of pipe tobacco and boiled cabbage and gun oil. There are books stacked on every surface, and a locksmith's tools laid out on oilcloth on the kitchen table like a surgeon's.
Katalin is sitting by the window with the lights off, the way you sit when you've been told to watch the street. When she sees you she stands up very fast, and for one moment she looks like she might run to you or run from you, and she isn't sure which.
"You came yourself," she says. "Good. I could not be sure."
{told_booth: Then her face changes. "Who did you tell?" she says. "Someone has been to my flat today. They knew about the tram." She doesn't wait for you to answer. She can read it on you.}
-> katalin_talk

= katalin_talk
* [Ask for the ledger] -> kat_ledger
* [Ask how she is — really] -> kat_how
* [Ask whose names are in it] -> kat_names
* {told_booth} [Tell her the truth: you told Booth about Line 5] -> kat_confess
+ {kat_ledger} [Make a plan for Saturday] -> drops
* -> drops

= kat_ledger
~ closer(-1)
"Not here." She almost laughs. "You think I carry it? It is in the embassy, in the cipher room, inside a book of tables nobody opens. I can bring it out once. Once. At the reception on Saturday, when there are two hundred people and everyone is drunk."
She looks at you hard. "And when I bring it out, I am finished. I cannot go back to Pécs. I cannot see my mother. You understand? I need to know you will get me out. Not your chief. You."
-> katalin_talk

= kat_how
~ closer(2)
For a moment she doesn't know what to do with the question. Then she sits down again.
"My mother is worse," she says. "They let me telephone once a week. Every time, a man listens. Every time, I think — this is the call where she says something wrong and they take her pension." She rubs her eyes. "I sleep two hours. I see men in grey coats in my soup." A small, awful smile. "And you? You also do not sleep, I think."
"Not much."
"Good," she says. "Then we are the same."
-> katalin_talk

= kat_names
~ evidence(1)
She hesitates, then takes a pencil and writes on the margin of one of Felix's newspapers. Not names. Codenames, the KGB ones, as she has seen them in the traffic. A West German in the Chancellery: KESTREL. A British trade attaché: MILLER. A man in the American embassy, senior, paid in gold coins, for eleven years: OLD MAN.
"Eleven years," she says. "Since before Vienna. They brought him here because he asked to come. Vienna is the best city for an old man to sell things."
-> kat_oldman

= kat_oldman
* {suspect_booth} ["Booth has been here eleven years."] -> kat_booth
* [Keep the thought to yourself] -> katalin_talk

= kat_booth
~ evidence(1)
~ closer(1)
She doesn't say yes. She doesn't say no. She looks at the stripes the streetlight makes through the blinds and says, "Your chief asked about me at the reception in June. By name. My real name. I have never been introduced to him." # achievement: read_the_room ; Read the Room ; Put Booth's name next to OLD MAN.
-> katalin_talk

= kat_confess
~ closer(1)
~ hotter(1)
"I told him," you say. "I told Booth about the tram. I'm sorry."
She looks at you for a long time. Felix, at the stove, has gone very still.
"Thank you for telling me," she says at last. "Most of you would not." She picks up her coat. "Then we change the plan. Not the tram. Not my flat. Saturday. The reception. You will be there. And you will not tell him."
-> drops

=== tram_ride ===
# chapter: 2 ; Dead Drops
# scene: vienna_tram_interior
# mood: noir
# music: city
Line 5 rattles through the grey morning. You sit at the back, ticket punched, watching every face that gets on.
{told_booth: You see them at the third stop: two men in raincoats who don't look at each other, who don't look at you, who look at everyone else. Booth's team. They're watching for her. If she gets on this tram, she's finished.}
At Praterstern, an old woman sits down beside you, puts a shopping bag between your feet, and gets off at the next stop without it.
In the bag: leeks, a loaf, a jar of pickles. And taped under the lid of the pickle jar, a key to a left-luggage locker at the Südbahnhof, and a note. Felix, Café Sperl. Two sugars.
{told_booth: One of the men in raincoats gets up and follows the old woman off the tram. You watch through the window as he catches up to her at the corner, and takes her elbow, very gently, and steers her toward a waiting car.}
{told_booth:
    ~ closer(-2)
}
~ evidence(1)
-> drops

=== drops ===
# scene: vienna_prater_wheel
# mood: fog
# music: wind
Saturday is three days away. Three days to build a way out for a woman who has none.
You need things. A clean passport for her, one the station hasn't seen. Something on paper that proves what you're starting to believe about OLD MAN, because without proof, a case officer who accuses a station chief is just a case officer looking for a new career. And a way across a border that isn't watched by people you work with.
The city is full of places where things are left for other people to find.
-> drops_hub

= drops_hub
{drops_hub > 3: Friday night. No more time.}
* [The giant Ferris wheel at the Prater — an old drop site of Booth's] -> drop_wheel
* [The Zentralfriedhof — a forger who owes you a favour] -> drop_cemetery
* [The left-luggage locker at the Südbahnhof] -> drop_locker
* [Booth's office, while he's at the ambassador's lunch] -> drop_office
+ {drops_hub > 2} [Enough. Saturday. The reception.] -> reception

= drop_wheel
~ hotter(1)
The Riesenrad turns slowly in the fog, its red cabins rising and vanishing into the grey like thoughts you're not supposed to have.
Booth used this drop in the seventies. It's in the old files: loose brick, third pillar, river side. Long retired. Nobody should be using it.
The brick is loose. Behind it, wrapped in oilcloth, is a cigarette tin. Inside the tin: a microfilm canister and three gold coins. Krugerrands.
Paid in gold coins, Katalin said. For eleven years.
~ microfilm = true
~ evidence(2)
~ suspect_booth = true
You put back the coins and take the film. Then you hear a cabin door clank open above you and somebody coming down the iron stairs, unhurried.
* [Hide behind the pillar and see who it is] -> wheel_hide
* [Walk away fast] -> drops_hub

= wheel_hide
~ hotter(1)
Grey overcoat. Western shoes. The man from the Café Landtmann, with the pale band on his wrist where a watch used to be.
He goes straight to the brick. Finds the tin. Opens it. Counts the coins. Sees the film is gone.
He doesn't swear. He doesn't look around. He just closes the tin and puts it in his pocket and stands there for a moment in the fog with his head bowed, like a man at a graveside. Then he says, quite clearly, in English, to nobody: "Tell Harlan the bird is off the line."
He walks away toward the Danube.
~ evidence(1)
-> heatcheck -> drops_hub

= drop_cemetery
~ passport = true
The Zentralfriedhof is a city of the dead larger than most cities of the living. Beethoven is here. So are two and a half million other people, including, in a mausoleum belonging to a family that died out in 1911, a forger called Pospischil, who works in the dead family's crypt because nobody ever visits.
Pospischil owes you for his nephew. He takes Katalin's photograph and looks at it for a long time.
"Pretty," he says. "Sad. All of them are sad." He names a price that you can just cover. "Austrian. Married name. A woman going to visit her sister in Trieste. Thursday."
It's ready Thursday, warm from the press. Margit Hollander, born Graz, 1951. It's good work. # achievement: paper_trail ; New Life ; Bought Katalin a name.
-> drops_hub

= drop_locker
~ ticket = true
{tram_ride: The key from the pickle jar fits locker 114.}
{not tram_ride: You work the locker number out from the tram ticket: Line 5 and the punch hole at position 14. Locker 114.}
Inside: a small suitcase with a change of clothes in a woman's size, three thousand schillings, and two second-class tickets for the night train to Venice, Saturday, 23:40, Südbahnhof. Two tickets.
Under the tickets, a note: If you come, come alone. If you don't come, I will understand. — K.
~ closer(1)
-> drops_hub

= drop_office
~ hotter(3)
You have eleven minutes. Booth's office smells of pipe smoke and Old Spice and leather. His safe is a 1950s Mosler with a combination dial, and the combination, according to an embassy legend you've never had reason to test, is his first wife's birthday.
It is.
Inside: ordinary things. Cables, cash for agents, a bottle of Laphroaig. And at the back, a ledger of his own — a small black notebook of payments he's made to his agents. Most of the sums are small and boring. But every quarter, going back eleven years, there's a payment received rather than paid, marked only with a little drawing of an old man with a cane.
~ evidence(2)
~ suspect_booth = true
You photograph three pages with your Minox. You're closing the safe when you hear his laugh in the corridor, the car-that-won't-start laugh, coming closer.
{pistol: Your hand goes to the pistol in your pocket. It would be so easy. It would also be the end of everything.}
* [Hide behind the door] -> office_hide
* [Brazen it out: you're looking for him] -> office_brazen

= office_hide
~ hotter(1)
He comes in, humming. Pours himself a Laphroaig. Stands at the window with his back to you for the longest ninety seconds of your life. Then he says to the window, conversationally, "Saturday's going to be a big night," and walks out again without his glass.
You don't know if he knew you were there. You don't know if that sentence was for you.
-> heatcheck -> drops_hub

= office_brazen
~ hotter(2)
"There you are," you say, as he walks in. "I was looking for you."
"In my office," Booth says.
"Door was open."
He looks at the safe. He looks at you. He smiles. "Saturday," he says, "you'll stay close to me at the reception. In case ORCHID needs a friendly face."
-> heatcheck -> drops_hub
