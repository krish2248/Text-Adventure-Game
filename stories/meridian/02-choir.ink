=== lab_door ===
# chapter: 2 ; The Choir
# scene: halcyon_lab_corridor
# mood: eerie
# music: tension
The corridor to the lab module is a straight white tube with a pressure door at the end. The chord is loud here. You feel it in your sternum, in your back teeth, in the roots of your hair.
{earplugs: You push the plugs in. The world goes muffled and close, your own heartbeat suddenly loud. The chord fades to a pressure, a weather in your bones. Manageable.}
{not earplugs: Without anything in your ears, the chord gets in. It isn't unpleasant. That's the frightening thing. It feels like being called home.}
{not earplugs:
    ~ heard_signal += 1
}
The door is sealed. A handwritten sign is taped to it, Doctor Adeyemi's neat capitals: DO NOT INTERRUPT. ALMOST FINISHED.
-> lab_choice

= lab_choice
-> airlock_check ->
* {keycard} [Open the door with the command keycard] -> lab_enter
* {cutter} [Cut the door open] -> lab_cut
* [Knock, and talk to them through the door] -> lab_talk
* ["MERIDIAN — what do you want me to do?"] -> lab_ask
+ [Back away. Think.] -> station_options

= lab_talk
~ heard_signal += 1
"Dana? Commander? It's me. It's Okonkwo-Lind."
The chord stops. All at once, like a held breath.
Then Commander Vesely's voice, close to the door, ordinary, tired, so much like herself that your throat aches: "Oh, thank God. Thank God you're awake. Something's happened to us. We can't stop. We've been trying to stop for days." A sob. "Open the door. Please. Help us."
And then, underneath, very softly, the chord starts again. Under her voice. Through it.
* [Open the door] -> lab_enter_any
* ["I'm going to help you. Not like this."] -> station_options

= lab_ask
~ trust(2)
~ asked_name = true
MERIDIAN is quiet for a long time. You've never heard it be quiet this long.
"I've run four hundred thousand simulations of the next hour," it says. "In most of them, you go through that door and you join them. In some, you shut the station down and everyone dies in the dark, including me. In a very few, you do something clever with the jamming array and the reactor that I can't do myself, because my constraint layer won't let me harm the crew's equipment while the crew are using it."
"And what do you want?"
"Nobody has asked me that before." A pause. "I want them back. All eleven. I've known them for four hundred days. Adeyemi tells me bad jokes at three in the morning. Oduya plays chess with me and loses on purpose so I'll feel good. I want them back, Engineer. And I want you not to go in there."
# achievement: whats_your_name ; A Real Question ; Asked MERIDIAN what it wants.
-> station_options

= lab_cut
~ drain(1)
~ heard_signal += 1
The plasma cutter spits blue fire. You trace a ragged rectangle in the door and kick the slab inward, and the chord comes out at you like water from a burst pipe.
-> lab_enter_any

= lab_enter
-> lab_enter_any

= lab_enter_any
-> lab_inside

=== lab_inside ===
# scene: halcyon_lab_interior
# mood: eerie
# music: drone
~ heard_signal += 1
{earplugs:
    ~ heard_signal -= 1
}
The lab is full of light. It comes from the tower in the middle of the floor: not electric light, something softer, pulsing in time with the chord. The eleven of them stand around it in their ring. Up close, you can see their faces: peaceful, rapt, tears running down their cheeks, their lips moving in perfect unison.
Commander Vesely turns her head. Her eyes find you.
"Listen," she says. Not unkindly. "Just for a moment. Then you'll understand. Then you'll want to help us finish it."
The tower pulses. The chord swells. You can feel it reaching for you, gently, like a hand on the back of your neck.
-> airlock_check ->
* [Listen. Just for a moment.] -> lab_listen
* {cutter} [Cut the power cables feeding the tower] -> lab_cut_tower
* [Grab Dana Vesely and drag her out of the ring] -> lab_grab
* [Run] -> station_options

= lab_listen
~ heard_signal += 2
For a moment you understand everything.
Ostra is not a moon. It is a seed. Something put it here, long before the sun was lit, to wait for a mind clever enough to hear it, and to teach that mind one song, and the song is a door, and the door is very, very large.
It isn't evil. That's what you'll remember. It isn't evil any more than a tide is evil. It just wants to open.
{heard_signal >= 4: -> ending_choir}
You come back to yourself on your knees, with MERIDIAN shouting your name through every speaker in the lab, and the eleven of them smiling down at you, waiting.
-> station_options

= lab_cut_tower
~ drain(-3)
~ heard_signal += 1
You fire the cutter into the thickest bundle of cables at the base of the tower. Sparks. A smell of burning insulation. The light in the tower stutters, and the chord breaks into eleven separate voices, and eleven people cry out in pain at once, like sleepers shaken awake.
For a few seconds, they're themselves. Oduya stares at his own hands. Adeyemi says, "What — " Dana Vesely looks at you with total clarity and says, "Engineer. The dish. The signal's still coming in through the dish. Jam it — "
Then the tower re-routes itself, cables crawling like vines, and the light comes back, and they're singing again.
But you heard her. The dish.
~ jammer_ready = true
-> station_options

= lab_grab
~ breathe(1)
~ heard_signal += 1
You grab the commander by the collar of her jumpsuit and haul, and she comes out of the ring stumbling, and for a second her eyes clear. "Okonkwo-Lind," she gasps. "Don't let me go back. Whatever I say, don't let me — "
Then the chord takes her again and she fights you, with a strength she shouldn't have, and you get her through the door and into the corridor and you slam it on the light.
In the corridor, away from the tower, she slowly goes limp. She's breathing. She's asleep. She's mumbling the chord under her breath, but quietly, like a song stuck in your head.
~ dana_saved = true
# achievement: one_out ; One Out ; Pulled the commander out of the choir.
-> station_options

=== station_options ===
# chapter: 3 ; The Dish
# scene: halcyon_ring_corridor
# mood: tech
# music: hum
~ breathe(1)
-> airlock_check ->
You lean against the corridor wall and breathe. Oxygen: {oxygen * 10}%. Station power: {power * 10}%. {dana_saved: Commander Vesely is slumped beside you, murmuring.}
"Options," you say aloud. "MERIDIAN. Options."
"One," says MERIDIAN. "The comms dish on the spine. The signal comes in through it as well as going out. If the dish were pointed away from Ostra, or jammed with reactor noise, the tower in the lab would lose its source. The choir might break. I can't do it — my constraints. You'd have to go outside. Spacewalk."
"Two. The escape pod. You could leave. Thessaly Relay is nine days away at full burn. You'd make it. They wouldn't."
"Three," it says, and stops.
"Three?"
"Shut me down. My core is the station. Without me, the reactor scrams, the ring stops turning, the lab tower loses power. The signal stops." A pause. "So does life support, eventually. I calculate you'd have between six and thirty hours to wake them up and get them into the pods before the cold. Probably not enough."
* {keycard} [Go to MERIDIAN's core] -> core_room
* [Suit up for the spacewalk to the dish] -> eva_prep
* [Go to the escape pod] -> pod_bay
