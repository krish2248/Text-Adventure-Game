=== reception ===
# chapter: 3 ; The Reception
# scene: embassy_ballroom
# mood: noir
# music: city
The Hungarian People's Republic celebrates the anniversary of something with a reception at its embassy on Bankgasse: chandeliers, a string quartet playing Liszt a little too fast, two hundred diplomats in evening dress pretending to like each other over Tokaji and little pastries shaped like swans.
You're here as Second Secretary for Agricultural Affairs, which means nobody talks to you about anything but wheat.
Booth is already here, at the centre of a knot of laughing men, his face pink with champagne. {drops.office_brazen: He lifts his glass to you across the room. Stay close, the gesture says.}
By the window, alone, holding a glass of mineral water he isn't drinking: the man in the grey overcoat, in a dinner jacket now. Someone tells you his name without being asked — Sokolov, Trade Mission. Nobody in Vienna believes the Trade Mission trades anything.
And at the far end of the ballroom, in a dark green dress with her hair up, carrying a tray of documents for the ambassador to sign, is Katalin. She doesn't look at you. She looks at the clock above the doors. 22:10.
-> rec_hub

= rec_hub
* [Make your way to Katalin, slowly, through the crowd] -> rec_katalin
* [Go and stand next to Booth, as he asked] -> rec_booth
* [Introduce yourself to Sokolov] -> rec_sokolov
+ {rec_katalin} [Follow her to the cloakroom] -> rec_cloak

= rec_booth
~ hotter(-1)
"There's my favourite agronomist," Booth booms, and drapes an arm around you, and introduces you to a Dutch trade delegate as "the only man in Vienna who understands fertiliser." Everyone laughs.
He doesn't let go of your shoulder. Under the laughter, very quietly: "When she comes out, she comes to me. I've got a car outside. You understand? This is above you now."
His breath smells of champagne and something under it, something like fear.
{suspect_booth: You think: eleven years of gold coins. You think: an old man with a cane.}
-> rec_hub

= rec_sokolov
~ hotter(2)
~ evidence(1)
Sokolov watches you come the way a heron watches a fish.
"The agronomist," he says, in good English. "I have read your reports on Austrian barley. Very boring. Very good cover." He sips his water. "You know who I am. I know who you are. Let us skip the dance." He nods across the ballroom, at Booth. "Your chief and I have known each other a long time. Since Saigon. Old friends."
"Why tell me that?"
"Because tonight, a young woman is going to do something very brave and very stupid," says Sokolov, "and I would prefer it was not for nothing." He sets his glass down. "If I wanted her dead, Second Secretary, she would be dead. Think about who does want that. Think about who has the most to lose from a list of names." # achievement: enemy_of_enemy ; Enemy of My Enemy ; Talked shop with the KGB.
-> rec_hub

= rec_katalin
At 22:20 she passes you with her tray, close enough that her sleeve brushes yours.
"{knows_sugar:Two sugars|Cloakroom}," she breathes, not looking at you. "{knows_sugar:Cloakroom.|Ten minutes.} Ten minutes."
Her hand is shaking. The documents on the tray rattle very softly, like dry leaves.
-> rec_hub

= rec_cloak
# scene: embassy_cloakroom
# mood: dark
~ hotter(1)
The cloakroom is a narrow room lined with furs and greatcoats, smelling of mothballs and other people's perfume. Katalin is already there, pretending to look for a coat. She pulls a book from inside her dress: a thin volume of cipher tables, the kind nobody reads. She opens it. Inside, the pages have been hollowed out, and in the hollow is a stack of onionskin paper covered in tiny handwriting.
The Black Ledger.
"Take it," she says. "Take it and—"
The door opens.
{told_booth or drops.office_brazen: It's Booth. Of course it's Booth.}
{not (told_booth or drops.office_brazen): It's Booth. You don't know how he knew. Maybe he just watched you leave the ballroom, the way you'd watch for a dog to go to where it buried a bone.}
He closes the door behind him and leans on it. He looks very tired.
"Well," he says. "Isn't this cosy." He holds out his hand. "I'll take that, kid. Then we'll all go home, and Miss Varga can go home, and nobody has to get hurt."
-> cloak_choice

= cloak_choice
~ ledger = true
* [Give Booth the ledger] -> company_man
* {pistol} [Draw your pistol] -> cloak_gun
* {intel >= 4} ["I know you're OLD MAN, Harlan. I have proof."] -> cloak_accuse
* [Shove past him with Katalin and run] -> cloak_run

= cloak_gun
~ drew_gun = true
~ hotter(2)
The pistol is in your hand before you've decided. Booth looks at it with a kind of weary professional interest, as if it's a car he once owned.
"Don't," he says. "You've never fired that at a person. I've fired mine at eleven. It changes you, and you don't get to change back."
Katalin is very still behind you.
"Move away from the door, Harlan."
He does. Slowly. "This ends with you in a cell or in the river, kid. You know that. There are two hundred people outside this door and half of them work for somebody."
You get Katalin out into the corridor. Behind you, Booth is already picking up the house phone.
-> escape

= cloak_accuse
~ evidence(1)
You tell him. The Riesenrad drop. The Krugerrands. {drops.drop_office: The black notebook in his safe, with the little old man drawn in the margins, photographed on your Minox.} {drops.wheel_hide: Sokolov's man, saying his first name to the fog.} OLD MAN, eleven years, since before Vienna.
Booth listens to all of it. Then he does something you don't expect. He sits down on a little gilt chair between the fur coats and puts his face in his hands.
"Saigon," he says, through his fingers. "Seventy-four. I had a girl like her. An asset. They found out. Sokolov — he was a major then — he said they'd let her live if I gave them one name a year. One name. Not even an important one." He looks up at you. His eyes are wet. "Then it was two names. And then it was the gold, because by then it didn't matter anymore. And she died anyway in seventy-five, when the city fell. Thirteen years ago. And I'm still giving them names."
"Then stop."
He looks at Katalin. He looks at the ledger. "Go on," he says. "Go. I'll give you an hour before I call anybody. That's the last thing I've got that's worth anything."
# achievement: confession ; Confession ; Made OLD MAN tell the truth.
-> escape

= cloak_run
~ hotter(3)
You hit the door with your shoulder and Booth goes sideways into a rack of furs. You grab Katalin's hand and run, through the service corridor, past a startled waiter, down a back stair that smells of cabbage and floor polish, out into the November night through the kitchen door.
Behind you, you hear Booth shouting in the corridor. Not for help. Into a telephone.
-> heatcheck -> escape

=== escape ===
# chapter: 4 ; The Night Train
# scene: vienna_street_night
# mood: rain
# music: rain
It's raining again. Bankgasse is a black mirror full of streetlights. Katalin has kicked off her shoes and is running barefoot beside you, the ledger clutched to her chest inside the hollow book.
22:51. The night train to Venice leaves the Südbahnhof at 23:40.
{ticket: You have two tickets in your coat.}
{passport: You have a passport that says she's Margit Hollander, going to see her sister in Trieste.}
{felix_ally: Felix's flat is twenty minutes away. He'd hide her. He'd die for her.}
{heat >= 7: Somewhere behind you, sirens. And a car with no lights, idling at the end of the street.}
"Where?" Katalin says. "Tell me where. I will trust you. Tell me."
* {ticket} [The night train. Now.] -> train_station
* [The embassy — straight to the ambassador, with the ledger and everything you have] -> ambassador
* {felix_ally} [Felix's flat. Hide her, then decide.] -> felix_hide
* [The Reichsbrücke. Sokolov will want to talk.] -> bridge

=== train_station ===
# scene: vienna_sudbahnhof
# mood: fog
# music: wind
The Südbahnhof is a cathedral of steam and pigeons and bad announcements. The Venice train is already on platform 4, breathing, its sleeper windows lit gold.
{passport: At the barrier, a border policeman takes Katalin's new passport, looks at Margit Hollander's photograph, looks at Katalin's face, wet and frightened and beautiful, and hands it back. "Gute Reise, Frau Hollander." Pospischil earned every schilling.}
{not passport: At the barrier, a border policeman asks for her papers. She has her real ones: a Hungarian diplomatic passport. He looks at it, and at her, and picks up his telephone.}
{not passport: -> station_caught}
{heat >= 8: -> station_caught}
You find your compartment. Two bunks, a little sink, a window full of rain. Katalin sits on the lower bunk and holds the ledger in her lap and doesn't let go of it.
"Now you decide," she says. "You can get off before the whistle. Take this to your people. Be a hero. Go home." She swallows. "Or you can stay on the train."
23:39.
* [Take the ledger, kiss her cheek, and get off the train] -> train_off
* [Stay on the train] -> night_train

= train_off
~ ledger = true
She gives you the ledger. Her hands are steady now.
"Make it count," she says. "Make it worth my mother."
You step off onto the platform as the whistle blows. The train pulls out into the dark with her face at the window, getting smaller, and smaller, and gone.
-> ambassador

= station_caught
~ hotter(3)
Two men in raincoats appear at the end of the platform. Then two more at the other end. Booth's team — or Sokolov's, or the Austrians'; in the rain, at night, everyone's raincoat is the same colour.
"Run," Katalin says, and pushes the ledger into your hands. "Run, you idiot. One of us."
-> heatcheck -> bridge

=== felix_hide ===
# scene: felix_flat_interior
# mood: noir
# music: city
Felix opens the door before you knock. He takes one look at Katalin's bare feet and her torn stockings and says nothing, just steps aside, and when she's inside he locks four locks behind her and puts a chair under the handle.
"Here she is safe tonight," he says. "Tomorrow, nobody is safe. You know that."
Katalin sits at the kitchen table among the locksmith's tools and puts the ledger down in front of her and stares at it like it's a bomb.
"So," she says. "Now you take it somewhere. And you choose who."
* [To the ambassador, tonight, with everything] -> ambassador
* [To Sokolov — trade it for Katalin's mother's safety] -> double
* [Burn it. No one gets it.] -> bury_it

=== ambassador ===
# scene: embassy_station_office
# mood: noir
# music: hum
The ambassador receives you at one in the morning in a silk dressing gown, with the deputy chief of mission and a Marine guard and the expression of a man who was promised a quiet posting.
You put the ledger on his desk. You tell him everything.
{intel >= 4: -> clean_hands}
{intel < 4: -> not_enough}

= not_enough
He listens. He turns the onionskin pages. He sighs.
"This is a list of KGB codenames in a Hungarian clerk's handwriting," he says, "and a theory about a decorated officer with twenty-six years' service. That's what I'll be told in the morning. That's what Langley will say." He closes it. "I'll send it to Washington. Through channels. Which, as you'll appreciate, run through your station chief."
Two days later, Booth is promoted to a desk at Langley. You are transferred to Lagos. You never find out what happened to Katalin, and every time a telephone rings at night, you think it might be her.
# ending: company_story ; Through Channels ; bad
-> END

=== clean_hands ===
# scene: embassy_station_office
# mood: day
# music: silence
The ambassador reads for a long time. The Krugerrands. {drops.drop_office: The photographs from the safe.} {reception.cloak_accuse: Booth's confession in the cloakroom, word for word.} {drops.wheel_hide: The man at the Ferris wheel, saying Harlan's name.} He reads it twice. Then he picks up the secure phone and asks for someone in Washington by first name.
Harlan Booth is detained at Schwechat airport at 6:14 the next morning, with a ticket to Lisbon and a briefcase full of gold coins. He doesn't resist. One of the Marines tells you later that he seemed almost relieved.
{train_station and not train_station.train_off: -> clean_hands_train}
{felix_ally or passport: Katalin Varga is flown to Frankfurt on a military transport three days later, then to Washington, under a name that isn't hers. Her mother is quietly brought out through Yugoslavia that spring, in the back of a truck full of apples, by people who owe your new boss a favour. You aren't allowed to know where they live now. Once a year, on the anniversary of the reception, an unsigned postcard arrives with a drawing of a coffee cup and two sugar cubes.}
{not (felix_ally or passport): -> exposed}
# ending: clean_hands ; Clean Hands ; good
-> END

= clean_hands_train
And somewhere south of Graz, on the night train to Venice, a woman travelling as Margit Hollander sleeps for nine hours straight, for the first time in two years. She'll write to you from Trieste. It'll take you a year to answer, because you'll have to find the right words, and it'll take her a week to answer that.
# ending: clean_hands ; Clean Hands ; good
-> END

=== exposed ===
# scene: vienna_street_rain
# mood: rain
# music: rain
But nobody had made a plan for her. You'd thought about the ledger, and about Booth, and about proof. You hadn't thought hard enough about the woman who carried it.
They find Katalin Varga four days later in the Danube Canal near the Schwedenbrücke. The Austrian police call it an accident. The Hungarian embassy calls it a tragedy. Sokolov sends a wreath with no card.
You get a medal in a room with no windows. You put it in a drawer.
Booth goes to prison for nineteen years. You visit him once. He asks if it was worth it. You don't answer, because you've been asking yourself the same thing every night, and the answer keeps changing.
# ending: exposed ; The Price of Proof ; bad
-> END

=== night_train ===
# scene: night_train_compartment
# mood: calm
# music: wind
The whistle blows. The train jerks, and the platform starts to slide away, and you're still on it.
Katalin looks at you as if she's trying to work out whether you're real.
"Your career," she says.
"I know."
"Your country."
"I know."
"You are an idiot," she says, and she's crying and laughing at the same time, "you are a complete idiot," and you sit down next to her on the narrow bunk while Vienna turns into suburbs and then into fields and then into dark.
Somewhere around Semmering, she opens the hollow book and looks at the ledger for a long time.
* [Keep it. Mail it to the ambassador from Venice.] -> night_train_mail
* [Open the window and let the pages go] -> night_train_burn

= night_train_mail
You post it from the Venice station at seven in the morning, in a plain brown envelope addressed to the ambassador, with a note in your handwriting that says only: Ask Harlan about Saigon.
Then you and Katalin walk out into a city made of water, and buy a coffee — two sugars — and don't look back.
You hear, a long time later, that Booth was arrested. You hear that your name was mentioned in the inquiry, not kindly. You hear that Katalin's mother got out through Yugoslavia, eventually, on a truck full of apples. You live in a town on the Istrian coast with a different name, and you teach English to the children of fishermen, and you sleep through the night.
# ending: night_train ; The Night Train ; secret
-> END

= night_train_burn
You open the window. The pages go out into the dark one by one, onionskin white, fluttering away over the Austrian fields like moths. Fifty names. Eleven years.
"Somebody will find one," Katalin says.
"Somebody always does."
In Venice you buy coffee with two sugars and walk until the sun comes up. Booth is never caught. Every few years, you read his name in a newspaper — a medal, a promotion, a funeral with full honours — and you feel something that is not quite regret.
# ending: night_train_burn ; Ashes Over Semmering ; neutral
-> END

=== company_man ===
# scene: embassy_cloakroom
# mood: dark
# music: drone
You hand him the ledger. You'd like to say you don't know why. You know exactly why: twenty-six years, a station chief's hand on your shoulder, a career, a pension, a country that would rather you didn't ask.
Booth tucks the hollow book inside his jacket and pats it. "Good," he says softly. "Good. That's the smart move. You'll go a long way."
Katalin doesn't say anything at all. She just looks at you, once, the way she looked at you in the Café Landtmann, as if she's sorry for you.
She's arrested by her own embassy's security men at 23:15, on the back stairs, with her shoes in her hand. You hear later that she was sent to Budapest. You don't hear anything after that.
The ledger is never seen again. Booth retires to Virginia with a medal. At his farewell party he makes a speech about loyalty, and he looks right at you when he says the word.
# ending: company_man ; Company Man ; bad
-> END

=== double ===
# scene: vienna_reichsbrucke
# mood: fog
# music: wind
Sokolov meets you at dawn on the Reichsbrücke, the Danube sliding below like dirty pewter.
He takes the ledger and flicks through it, nodding, like a man checking a restaurant bill.
"Her mother will be moved to a good hospital in Budapest," he says. "My word. For what it is worth, my word is better than your chief's." He tucks the book away. "And you, Second Secretary? You understand what you have done? You have given us a list of our own people. That is very valuable. Valuable people get asked to be valuable again."
He gives you a card. Just a phone number.
"Not this year," he says. "Maybe not next. But one day the phone will ring."
Eleven years later, you are station chief in Vienna. The phone rings. You have a young officer now, sharp, a little too sharp, who has started asking you questions. You look at her across your desk and you feel very, very old.
# ending: double ; Old Man ; secret
-> END

=== bury_it ===
# scene: felix_flat_interior
# mood: embers
# music: fire
You put the onionskin pages in Felix's stove one by one. Katalin watches. She doesn't stop you.
"Fifty names," she says. "Fifty men who keep their pensions."
"And one woman who keeps her life."
Felix gets her out to Bratislava in the boot of a locksmith's van, and from there to Pécs, to her mother, where she goes back to being a clerk in a provincial office and never touches a cipher again. She doesn't write. That's the deal.
Booth stays. Booth stays for six more years and you work for him for four of them, smiling at his jokes, and some nights you lie awake and count the names you didn't read before you burned them.
# ending: bury_it ; Bury It ; neutral
-> END

=== bridge ===
# scene: vienna_reichsbrucke
# mood: fog
# music: tension
# sfx: footsteps
The Reichsbrücke at midnight, fog off the Danube so thick the far bank is a rumour.
Sokolov is waiting under a lamp, smoking. {ledger: You still have the ledger inside your coat.}
"So," he says. "You came to me. Good." Then his eyes move past you, and his face changes.
Booth is walking toward you out of the fog, alone, his hands in his pockets.
"Hello, Yuri," Booth says. "Hello, kid." He looks at the ledger in your hands. "I can't let that go anywhere. You understand. Thirteen years. I can't."
His hand comes out of his pocket. There's a gun in it.
* {pistol} [Draw yours] -> bridge_gun
* [Throw the ledger in the river] -> bridge_river
* [Step between him and Sokolov and talk] -> bridge_talk

= bridge_gun
~ shot_fired = true
~ drew_gun = true
# sfx: gunshot
Two shots. They sound small in the fog, like doors closing in another building.
Booth sits down on the wet pavement with a look of mild surprise, as if he's dropped something and can't remember what. Sokolov hasn't moved.
"Go," says Sokolov quietly. "Go now. I was never here. Neither were you."
You're on a plane to Washington by noon, with a ledger and a story nobody wants to hear and a man's blood still under your fingernails. You hand in your badge before they can take it. Booth lives, as it turns out. He testifies against no one. You read about Katalin years later, in an obituary in a Hungarian paper: a retired clerk, beloved by her nieces, who never married.
# ending: danube ; The Danube Bridge ; bad
-> END

= bridge_river
The ledger hits the black water and the river takes it like it takes everything.
Booth lowers the gun. He looks at the water for a long time. "That's that, then," he says, and he sounds almost disappointed.
"No," says Sokolov. "That is not that." He drops his cigarette. "I have a copy, Harlan. We always keep a copy. And I think I am finished with you."
Booth is found in the Danube Canal three days later. The coroner says he slipped. You're quietly brought home. Nobody ever tells you what happened to Katalin, and you're too afraid to ask.
# ending: river ; What the River Takes ; bad
-> END

= bridge_talk
"Harlan. Look at me. It's over. Sokolov knows. I know. If I don't walk into the embassy tomorrow, the ambassador gets a letter. You can't shoot everyone."
It's a bluff. There's no letter. But Booth is tired, and wet, and fifty-nine, and he has been carrying this for thirteen years.
The gun wavers. Then he hands it to you, butt first.
"Take me in," he says. "God help me. Take me in, kid."
You walk Station Chief Harlan Booth back to the American embassy through the fog at one in the morning, and he talks the whole way: Saigon, the girl, the first name he gave up, the gold. By the time you reach Boltzmanngasse, you've heard the whole confession.
{intel >= 3: -> clean_hands}
-> exposed

=== burned ===
# scene: vienna_police_station
# mood: noir
# music: city
You've been too loud. Too many people have seen your face in too many places it shouldn't be.
They pick you up on the Mariahilfer Straße at eleven in the morning: two polite men from the Austrian State Police, who know your real job, your real name and the name of your first dog. By the afternoon you're declared persona non grata. By evening you're on a plane.
At Dulles, nobody meets you. At Langley, nobody asks about ORCHID. Your desk has already been given to someone else.
Months later, in a dead-letter office in Virginia, you find a postcard addressed to you at the Vienna embassy, forwarded four times. A picture of the Riesenrad in the fog. On the back, in a careful Hungarian hand: I waited.
# ending: burned ; Burned ; bad
-> END
