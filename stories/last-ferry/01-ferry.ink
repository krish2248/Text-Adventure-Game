# title: The Last Ferry
# genre: Outbreak Thriller
# skin: cinema
# blurb: Port Ellery has one ferry left, and it leaves at dawn. Between you and the harbour: four miles of a town that stopped being a town yesterday, and a nine-year-old who needs you to know what you're doing.
# palette: #0b0f14,#3d4a57,#ff7a1a
# hud: health:Health:10, hours:Hours to dawn:6, noise:Noise:10
# items: keys:Car keys, bat:Cricket bat, radio:Walkie-talkie, insulin:Insulin, flare:Road flare, ticket:Ferry pass

VAR health = 7
VAR hours = 6
VAR noise = 2
VAR keys = false
VAR bat = false
VAR radio = false
VAR insulin = false
VAR flare = false
VAR ticket = false
VAR mia_trust = 3
VAR bitten = false
VAR helped_mr_singh = false
VAR took_car = false

-> kitchen

=== function hurt(n) ===
~ health = MAX(MIN(health - n, 10), 0)

=== function tick(n) ===
~ hours = MAX(hours - n, 0)

=== function loud(n) ===
~ noise = MAX(MIN(noise + n, 10), 0)

=== status ===
{health <= 0: -> ending_overrun}
{hours <= 0: -> ending_missed}
{noise >= 10: -> ending_overrun}
->->

=== kitchen ===
# chapter: 1 ; Midnight
# scene: ellery_apartment_kitchen
# mood: dark
# music: tension
Midnight in your sister's kitchen. The power's been out since nine. The radio on the counter, on batteries, keeps repeating the same eleven words in the same calm woman's voice: The final evacuation ferry departs Port Ellery harbour at six a.m.
Your sister went to the hospital at four this afternoon, because she's a nurse and they called everyone in. She hasn't answered her phone since six. Her daughter, Mia, nine years old, Type 1 diabetic, is sitting at the kitchen table in her pyjamas and her school shoes, holding a backpack with both arms, watching you.
"Mum said if she didn't come back, you'd take me to the ferry," Mia says. "She said you'd know what to do."
You do not know what to do. You fix photocopiers for a living.
Outside, somewhere down the street, someone is screaming. Then they stop. The stopping is worse.
* [Check the fridge for Mia's insulin] -> kitchen_insulin
* [Look out the window first] -> kitchen_window
* [Get her coat on. You're leaving now.] -> stairwell

= kitchen_insulin
~ insulin = true
~ tick(1)
Two pens in the butter tray, one half-used. A spare box in the door. You put them in a lunchbox with an ice pack and put the lunchbox in Mia's backpack and zip it shut, and she watches you do it with total attention.
"Two units if I'm high, I do it myself," she says. "I just need you to remember."
"I'll remember."
~ mia_trust += 1
-> kitchen

= kitchen_window
Harbour Road, four floors down, lit orange by a car burning at the corner. People moving in the street — not running, which is what you'd expect, but walking, slowly, in a loose crowd, toward the noise of the fire like moths. One of them is wearing a hospital gown.
Your sister's car is parked right below, keys on the hook by the door. Harbour Road goes straight to the ferry terminal. Four miles. Through them.
~ keys = true
-> kitchen

=== stairwell ===
# scene: ellery_stairwell
# mood: dark
# music: tension
{not kitchen.kitchen_insulin: Halfway down the first flight, Mia stops dead. "My insulin," she says. "It's in the fridge." You go back up. It costs you time you'll want later.}
{not kitchen.kitchen_insulin:
    ~ insulin = true
    ~ tick(1)
}
The stairwell is pitch dark. On the second-floor landing, a door is open, and inside, someone is moving around a dark flat, bumping into furniture, making a low, wet, patient sound.
On the third floor, Mr. Singh from 3B is standing in his doorway with a torch and a cricket bat, in his dressing gown, eighty years old and furious.
"They're on the second floor," he whispers. "I heard Mrs. Kowalski go. I've been waiting for someone to come by so I'm not the only one going down." He looks at Mia. "Ferry?"
* ["Come with us."] -> singh_join
* [Ask to borrow the bat] -> singh_bat
* [Slip past quietly — he'll slow you down] -> landing

= singh_join
~ helped_mr_singh = true
~ mia_trust += 1
He nods once, like a man accepting a dinner invitation, and falls in behind you with the torch.
-> landing

= singh_bat
~ bat = true
He looks at the bat, and at you, and hands it over. "Bowled for Lancashire seconds in 1971," he says. "Look after it." And he steps back inside 3B and locks the door, and you hear him dragging furniture against it.
-> landing

=== landing ===
# scene: ellery_stairwell
# mood: danger
# music: tension
# sfx: footsteps
On the second-floor landing, something comes out of the dark flat.
It used to be Mrs. Kowalski, who fed the pigeons and complained about the bins. It's still wearing her cardigan. It turns its head toward the sound of your breathing, slowly, the way you'd turn toward a radio station you only half recognise.
* {bat} [Swing the bat] -> landing_bat
* [Freeze. Hand over Mia's mouth. Don't move.] -> landing_freeze
* [Rush past it down the stairs] -> landing_rush

= landing_bat
~ loud(2)
~ hurt(1)
You swing. It's the worst thing you've ever done and it takes less than a second. It's also very loud, and somewhere below, on the first floor, things start bumping into doors.
-> status -> street

= landing_freeze
~ tick(1)
You don't move. Mia doesn't move. {helped_mr_singh: Mr. Singh, behind you, switches off the torch.} The thing that was Mrs. Kowalski stands on the landing for a long, long time, tilting its head, listening.
Then it shuffles back into the dark flat and you hear it start bumping into the furniture again.
~ mia_trust += 1
-> status -> street

= landing_rush
~ loud(2)
~ hurt(2)
You go for it. Mia's hand in yours. It reaches for you as you pass and its fingers close on your sleeve — cold, strong — and you tear free and take the last flight three steps at a time. There's a sting on your forearm. A scratch, you tell yourself. Just a scratch.
{not helped_mr_singh:
    ~ bitten = true
}
{helped_mr_singh: Behind you, Mr. Singh shouts something, and there's a thud, and then he's beside you in the lobby, breathing hard, his dressing gown torn. "Go," he says. "Don't stop."}
-> status -> street

=== street ===
# chapter: 2 ; Harbour Road
# scene: ellery_harbour_road
# mood: embers
# music: fire
~ tick(1)
Harbour Road at one in the morning. The burning car at the corner throws everything into orange and black. Shapes stand in the firelight, swaying, facing the flames.
Your sister's car is right there. Keys in your pocket. {not keys: Except you didn't take the keys. They're on the hook by the door, four floors up.}
Four miles to the harbour.
* {keys} [Take the car — fast, but loud] -> car
* [Go on foot through the back alleys — slow, but quiet] -> alleys
* [Go down to the beach and walk along the shoreline] -> beach

=== car ===
# scene: ellery_car_interior
# mood: danger
# music: tension
# sfx: engine
~ took_car = true
~ loud(3)
The engine is the loudest sound in the world. Every head in the firelight turns at once.
You pull out. They come — not fast, but from everywhere, out of doorways and side streets, stepping into the headlights. You can't stop. You don't stop. Mia has her face in her knees and her hands over her ears.
Half a mile down Harbour Road, the street is blocked: a bus on its side, a police car crushed under it, and a crowd of shapes around it.
* [Ram through the gap between the bus and the wall] -> car_ram
* [Reverse, take the hill road round] -> car_hill

= car_ram
~ hurt(2)
~ loud(2)
Metal screams. The wing mirror goes. Something hits the windscreen and leaves a starburst of cracks. And then you're through, out the other side, the car limping, one headlight dead.
A mile and a half from the harbour, the engine dies with a sound like a cough. Steam pours from under the bonnet. You're on foot after all.
-> status -> harbour_approach

= car_hill
~ tick(1)
The hill road climbs above the town. From up here you can see all of Port Ellery: the fires, the darkness, and down at the harbour, lit up like a stage, the white ferry at the pier, with a crowd of living people pressed against the fence, and soldiers on the gangway.
You also see, on the hill road, the roadblock: two army trucks across the road, and a soldier waving a torch.
-> checkpoint

=== alleys ===
# scene: ellery_back_alley
# mood: dark
# music: night
~ tick(2)
~ loud(-1)
The alleys behind Harbour Road are narrow, dark, full of bins and washing lines and back gates. You move from shadow to shadow, Mia's hand in yours, {helped_mr_singh: Mr. Singh behind with the torch off,} stopping at every corner to listen.
At the back of the chemist's on Station Street, the door is open. Inside: shelves, a till, a dead torch, and a walkie-talkie on the counter, squawking softly. "...anyone receiving... Ellery Lifeboat Station... we have a boat... anyone with kids..."
~ radio = true
* [Answer the radio] -> radio_call
* [Keep moving — the ferry's the plan] -> harbour_approach

= radio_call
~ tick(1)
~ mia_trust += 1
"This is — " you don't know what to call yourself. "I've got a kid. Nine. Diabetic. We're on Station Street."
A pause, then a woman's voice, Scottish, calm. "Right. Lifeboat station's at the north end of the beach. I've a boat and room for six. I'm leaving at four, not a minute after, ferry or no ferry. If you're here, you're on."
Four. Two hours earlier than the ferry. Closer than the harbour, too: down the beach, not through the town.
* [Head for the lifeboat station] -> lifeboat
* [Stick with the ferry] -> harbour_approach

=== beach ===
# scene: ellery_beach_night
# mood: fog
# music: sea
~ tick(1)
The beach is the only quiet place in Port Ellery. The tide's out; the sand is hard and wet and silver under a bit of moon. The town burns orange above the sea wall, but down here there's just the hiss of the waves and the cold wind.
Mia walks close beside you. "I like the beach," she says. "Mum brings me on Sundays." Then she doesn't say anything else for a while.
Half a mile along, there's a figure sitting on the sand at the waterline, alone, facing the sea. A woman in hospital scrubs.
* [Go closer] -> beach_nurse
* [Give her a wide berth] -> beach_past

= beach_nurse
~ tick(1)
It's not your sister. You knew it wouldn't be. It's a younger woman, a doctor's badge on her scrubs, sitting with her knees up, and when she looks up at you, her eyes are hers. Human. Exhausted.
"Don't come closer," she says. She lifts her arm. There's a bandage on it, soaked dark. "I've got maybe an hour. I came down here so I wouldn't hurt anyone."
She looks at Mia. "Is that Rachel's girl? Rachel Okafor's? From A and E?"
Mia goes very still.
"Your mum got out," the doctor says. "I saw her get on the first army truck to the ferry at ten. She was going to find you. She's on the ferry, love. She'll be waiting."
Mia makes a sound you'll never forget.
~ mia_trust += 2
"Go," the doctor says. "The lifeboat station's at the end of the beach. They might have room. And there's a road flare in my bag. Take it. I won't need it."
~ flare = true
-> beach_past

= beach_past
At the north end of the beach, the old lifeboat station sits on its slipway. There's a light in the window.
* [Go to the lifeboat station] -> lifeboat
* [Cut up through the town to the ferry] -> harbour_approach

=== lifeboat ===
# chapter: 3 ; The Water
# scene: ellery_lifeboat_station
# mood: calm
# music: sea
{hours >= 2: The lifeboat station's doors are open, and a woman in a yellow drysuit is loading jerrycans into an orange inshore boat on a trailer. She looks up as you come in. "You'll be the one with the kid," she says. "Good. In you get."}
{hours >= 2: -> ending_lifeboat}
You get there too late. The boat is gone, its trailer empty on the slipway, the doors swinging in the wind. Far out to sea, a single small light bobs away north.
On the workbench, a note weighed down with a spanner: WAITED TILL 4:10. SORRY. FERRY'S STILL ON. RUN.
-> harbour_approach

=== checkpoint ===
# scene: ellery_army_checkpoint
# mood: danger
# music: tension
The soldier is nineteen, maybe, his face grey under his helmet, his rifle pointed somewhere near your feet. "Stop there! Show me your arms. Both of you. Sleeves up."
He's checking for bites.
{bitten: You stand very still. Your arm. You'd thought it was a scratch from the car. It isn't.}
{bitten: -> ending_bitten}
You roll your sleeves up. Mia rolls up hers. He looks for a long time, with a torch.
"Ferry's full," he says. "They're only taking kids and medical now. Kids and medical." He looks at Mia, and at you. "She can go. You can't."
* ["Take her. Please."] -> ending_goodbye
* ["We go together or not at all."] -> checkpoint_argue
* {flare} [Light the road flare and run past while he's blinded] -> checkpoint_flare

= checkpoint_argue
{mia_trust >= 6: Mia steps forward. She pulls the insulin lunchbox out of her backpack and holds it up. "I'm diabetic," she says, very clearly, in the voice of a child who has explained this to a lot of adults. "I'm Type 1. I need someone who knows my doses. My mum's a nurse, she's on the ferry, but she doesn't know I'm here. This is my uncle. He knows my doses. I need him."}
{mia_trust >= 6: The soldier looks at her for a long moment. Then he radios something, listens, and waves you both through. "Medical," he says. "Go. Go."}
{mia_trust >= 6: -> ending_ferry}
He shakes his head. "I'm sorry. I've got orders. Kids and medical."
-> ending_goodbye

= checkpoint_flare
~ loud(4)
The flare goes up red and blinding in his face. You grab Mia and run past him down the hill road, and he doesn't fire — he could, you'll think later, and he doesn't.
-> status -> harbour_gate

=== harbour_approach ===
# scene: ellery_harbour_streets
# mood: embers
# music: fire
~ tick(1)
~ loud(1)
The streets near the harbour are full of the living: crowds pushing toward the terminal, carrying suitcases, children, pets, a man with a television. And at the edges of the crowd, the others, drawn by the noise, closing in.
{noise >= 6: They've followed you. There's a whole crowd of them behind you now, slow but endless.}
-> status -> harbour_gate

=== harbour_gate ===
# chapter: 4 ; Dawn
# scene: ellery_ferry_terminal
# mood: dawn
# music: tension
# sfx: alarm
The ferry terminal gate. Chain-link fence, soldiers, a scrum of people. The white ferry at the pier with its ramp still down, and the sky over the sea going grey with dawn. A soldier on a loudspeaker: "Children and medical only! Children and medical!"
{hours >= 2: You have time. Not much, but time.}
{hours < 2: The ferry's horn sounds. Five minutes.}
Mia is holding your hand so hard it hurts.
* [Push to the front with Mia] -> gate_push
* [Lift Mia over the fence to the soldiers] -> ending_goodbye
* {radio} [Radio the lifeboat — maybe she's still offshore] -> gate_radio

= gate_push
~ hurt(2)
~ tick(1)
-> status ->
{bitten: -> ending_bitten}
You push. You're shoved, elbowed, a man in a suit punches you in the ear. You keep Mia in front of you, between your arms, like a boxer's guard.
{mia_trust >= 5 and insulin: At the gate, Mia holds up her insulin lunchbox and shouts the words she's been rehearsing all night — diabetic, Type 1, mum's a nurse, uncle knows my doses — and the medic at the gate looks at her, and at you, and pulls you both through.}
{mia_trust >= 5 and insulin: -> ending_ferry}
At the gate, the soldier takes Mia. He doesn't take you.
-> ending_goodbye

= gate_radio
~ tick(1)
"...lifeboat, it's — the uncle. With the kid. We're at the ferry gate. We can't get through."
Static. Then the Scottish voice: "Slipway at the end of the pier. Two minutes. I'll not wait three."
You run.
-> ending_lifeboat

=== ending_ferry ===
# scene: ellery_ferry_deck
# mood: dawn
# music: sea
The ferry ramp goes up behind you with a clang. The deck is packed with people, wrapped in foil blankets, crying, sleeping, staring at the town.
Mia sees her before you do. A woman in nurse's scrubs at the rail on the upper deck, scanning every face that comes aboard, with the look of someone who has been doing it all night.
"MUM!"
You'll never forget the sound Rachel makes. Or the way she holds her daughter. Or the way, over Mia's head, she looks at you, and mouths: thank you, thank you, thank you.
The ferry pulls away from Port Ellery as the sun comes up. You stand at the rail and watch the town get smaller, and the smoke get smaller, and you hold your sister's hand without either of you saying anything at all.
# ending: ferry ; The Last Ferry ; good
{helped_mr_singh: -> singh ->}
-> END

= singh
Mr. Singh is on the ferry too, it turns out, in his torn dressing gown. He bowled his way through the second-floor landing for Lancashire, he tells everyone. He tells it differently every time. # achievement: lancashire_seconds ; Lancashire Seconds ; Brought Mr. Singh along.
->->

=== ending_lifeboat ===
# scene: ellery_lifeboat_sea
# mood: dawn
# music: sea
The orange inshore boat bounces out through the surf with six people in it and an engine roaring, and Port Ellery falls away behind you into smoke and dawn.
The woman in the yellow drysuit is called Morag. She's been a lifeboat helm for twenty-two years. "Worst shout I've ever had," she says, cheerfully, and gives Mia a chocolate bar from a waterproof tin, and asks her what her blood sugar's like, and Mia tells her, in detail.
At noon you come into a harbour on the Isle of Arran full of fishing boats and people with blankets. And on the quay, against all sense, against all odds, because the ferry docked there an hour before you, a woman in nurse's scrubs is standing with her hand over her mouth.
# ending: lifeboat ; Morag's Boat ; secret
-> END

=== ending_goodbye ===
# scene: ellery_ferry_terminal
# mood: dawn
# music: silence
You kneel down. You check her backpack: insulin, lunchbox, ice pack. You tell her two units if she's high, that she does it herself, that she just needs someone to remember. She knows. She's always known. She was telling you so you'd have something to do.
"Your mum's going to find you," you say. "She's a nurse. She's on that boat."
"Come with me."
"I'll get the next one."
She knows there isn't a next one. She lets the soldier take her anyway, because she's nine and brave and she's been watching you all night, and she's learned that sometimes you do the thing that hurts because it's the right thing.
The ferry pulls away as the sun comes up. You stand at the fence until it's gone. Then you turn around and walk back up into the town to see who else needs help.
# ending: goodbye ; The Fence ; neutral
-> END

=== ending_missed ===
# scene: ellery_ferry_terminal
# mood: dawn
# music: silence
The ferry's horn sounds as you round the last corner.
You run. Mia runs. You reach the fence as the ramp lifts, and the ferry slides away from the pier into the grey dawn, its decks crowded with people who made it.
You stand at the fence with your fingers through the wire and watch it go.
"There'll be another boat," Mia says. "Mum will send one."
You don't say anything. You take her hand, and turn around, and start thinking about how to survive the next day, and the one after that, in a town that has stopped being a town.
# ending: missed ; Missed the Boat ; bad
-> END

=== ending_overrun ===
# scene: ellery_harbour_road
# mood: danger
# music: drone
Too loud. Too slow. Too many.
They come out of every doorway at once. You get Mia onto the roof of a bus shelter and stand at the bottom with {bat: Mr. Singh's cricket bat}{not bat: your bare hands} and you hold them off for longer than you'd have believed possible.
Long enough. When the army truck comes down Harbour Road at dawn with its loudspeaker going, the soldiers find a nine-year-old on a bus shelter roof, holding an insulin lunchbox, who tells them exactly what her doses are.
They don't find you. Mia never stops looking.
# ending: overrun ; Long Enough ; bad
-> END

=== ending_bitten ===
# scene: ellery_army_checkpoint
# mood: danger
# music: silence
The soldier sees it at the same time you do. His rifle comes up.
"Don't," you say. "Wait. Please." You put your hands up. You look at Mia. "Go with him. Go with him now. Don't look back. Promise me."
She promises. She's crying so hard she can barely speak, but she promises.
The soldier takes her hand. He walks her down the hill road toward the harbour, and the ferry, and her mother, and he doesn't look back either, which is a kindness you'll think about for the hour you have left.
You sit down on the kerb and watch the sun come up over the sea. It's beautiful. You hadn't expected that.
# ending: bitten ; Sunrise ; bad
-> END
