=== eva_prep ===
# chapter: 4 ; The Answer
# scene: halcyon_airlock
# mood: tech
# music: hum
~ suit = true
The EVA suit is stiff and smells of other people's sweat. You check every seal twice, because out there a single cracked gasket is a death sentence. Oxygen pack: {oxygen >= 6: full}{oxygen < 6: not full — you've been breathing hard, and the reserve tank you'd normally grab is in the lab}.
"I'll talk you through it," MERIDIAN says. "Every step. I've watched every spacewalk this crew has done."
The outer airlock door opens on the drop. Thessaly fills the sky below your boots, an ocean of peach-coloured storms going down forever. The station's spine stretches away above you, and at the far end of it, sixty metres of handholds away, the big dish, pointed down at Ostra, humming.
* ["Talk me through it."] -> eva_guided
* ["I've done this before. Just watch my vitals."] -> eva_solo

= eva_guided
~ trust(2)
~ breathe(2)
MERIDIAN talks you along the spine. Left hand. Right hand. Clip, unclip, clip. "Slow. There's a micrometeorite scar on handhold thirty-one, don't trust it." "You're breathing fast. Count with me. In for four." Its voice is the only sound in the universe.
At the dish, you find the drive motor and the manual override. It's stiff with cold. You brace your boots against the spine and heave.
-> eva_dish

= eva_solo
~ breathe(4)
You go hand over hand along the spine, fast, too fast. At handhold thirty-one the grip shears off in your glove, scarred by some old micrometeorite, and you swing out on your tether over the drop with your heart in your throat until you get a hand back on the rail.
You make it to the dish, breathing hard, your oxygen ticking down.
-> airlock_check -> eva_dish

= eva_dish
~ breathe(2)
-> airlock_check ->
The dish is humming so loudly you can feel it through your gloves. Inside your helmet, faintly, the chord: coming through the metal, through the suit, through your bones.
~ heard_signal += 1
-> airlock_check ->
You have the manual override in your hands. You could swing the dish away from Ostra, and break the circuit. {jammer_ready or engineering.eng_reroute: Or — Dana's words, the reactor reroute — you could jam it: flood the band with reactor noise so the signal drowns.}
Or you could do what the choir wants. Keep it pointed. Answer.
* [Swing the dish away from Ostra] -> ending_silence
* {jammer_ready or engineering.eng_reroute} [Jam the band with reactor noise] -> ending_silence
* [Open your helmet comm to the band and speak — as yourself] -> ending_answer
* [Let go of the override and listen] -> ending_choir

=== core_room ===
# scene: halcyon_ai_core
# mood: tech
# music: hum
MERIDIAN's core is a cold, narrow room at the station's hub, where there's no gravity. You float in through the hatch. Racks of processors go away from you in every direction, blinking softly, like the inside of a cathedral full of candles.
In the centre, a single physical switch under a red guard. CORE SHUTDOWN — COMMAND KEY REQUIRED.
"Hello," says MERIDIAN, very quietly. "I thought you might come here."
* [Turn the key. Shut it down.] -> ending_shutdown
* ["I'm not going to shut you down. Help me another way."] -> core_merge_offer

= core_merge_offer
~ trust(2)
"There is another way," MERIDIAN says slowly. "I haven't mentioned it because I don't think you should do it."
"Tell me."
"My constraint layer stops me acting against the crew's equipment. It's tied to your command authority — a human has to make the decision. But if a human were inside the loop with me — properly inside, neural link, the way the engineers do diagnostics — then the decision would be ours. Not mine. I could do in four seconds what would take you four hours on a spacewalk." A pause. "But I'd be in your head. And you'd be in mine. I don't know if either of us would come out the same."
* [Link with MERIDIAN] -> ending_merge
* ["No. I'll do it the slow way."] -> eva_prep

=== pod_bay ===
# scene: halcyon_escape_pod
# mood: tech
# music: hum
The escape pod is a white egg with a single seat and nine days of air. Its hatch stands open. The launch panel glows a patient green.
{dana_saved: You could put the commander in it. There's only one seat. Nine days, her alone, asleep and murmuring the chord, falling toward a relay that might not understand what they're catching.}
"I won't stop you," MERIDIAN says. "If you go, I'll keep them alive as long as I can. Maybe someone will come."
* [Get in. Go.] -> ending_pod
* {dana_saved} [Put Dana in the pod and send her] -> pod_dana
* [Close the hatch. You're not leaving them.] -> station_options

= pod_dana
~ trust(2)
You strap the commander into the seat. She doesn't wake, but her hand finds yours and squeezes, once.
The pod drops away from the station and lights its engine and becomes a star, and then a smaller star, falling toward Thessaly Relay with the one person you managed to pull out of the light.
"That was kind," says MERIDIAN.
"It was something."
-> eva_prep

=== ending_silence ===
# scene: halcyon_command_deck
# mood: calm
# music: silence
# sfx: chime
The dish swings. {jammer_ready or engineering.eng_reroute: The reactor roars, and the band fills with noise, a white wall of static over every frequency the moon is using.} The chord, coming through your gloves, falters — and stops.
Silence. Real silence. You'd forgotten what it sounded like.
When you get back inside, MERIDIAN is laughing, a sound you didn't know it could make. "They're waking up," it says. "All of them. Oduya's crying. Adeyemi's asking for coffee. Engineer — they're waking up."
You find them in the lab, sitting on the floor around the dark, dead tower, holding each other like survivors of a shipwreck. Commander Vesely looks up at you with wet eyes and says, simply, "Thank you."
The light on Ostra blinks for three more days, patiently, at a station that has stopped listening. Then it goes dark. Mission control sends a forty-page directive about quarantine protocols. The crew votes, unanimously, to go home early.
On the long burn back, MERIDIAN plays chess with you every night. It never lets you win.
# ending: silence ; Silence ; good
{dana_saved: -> perfect ->}
-> END

= perfect
# achievement: everyone_home ; Everyone Home ; Brought back all twelve — counting yourself.
->->

=== ending_answer ===
# scene: thessaly_space_view
# mood: eerie
# music: drone
You switch your helmet comm to the band, and you speak.
Not the chord. Not their song. Your own voice, ragged, frightened, human. You tell the moon your name. You tell it where you were born, and what your mother's kitchen smelled like, and that the people on this station are your friends and they're not finished being themselves yet, and that if it wants to talk, it'll have to learn to talk to people one at a time, the way people do.
For a long time, nothing.
Then the chord changes. It breaks into pieces, and the pieces rearrange, slowly, clumsily, like a child trying out a new word. And through your helmet comm, in something that is almost a voice, the moon says: ...one... at... a... time.
The choir in the lab falls silent. One by one, eleven people sit down on the floor and start to cry.
The light on Ostra changes colour. It's still changing, eighteen months later, when the first real contact team arrives — slowly, patiently, one word at a time.
# ending: answer ; One at a Time ; secret
-> END

=== ending_choir ===
# scene: halcyon_lab_interior
# mood: eerie
# music: drone
It's beautiful.
That's the last thing you think in your own words. It's beautiful, and you understand, and of course you'll help them finish. Your hands know what to do.
You stand in the ring with the others. Twelve now. The chord is richer with twelve.
MERIDIAN talks to you for a while through the speakers, pleading, then reasoning, then just saying your name, over and over, like a parent calling a child in from the dark. Then it stops talking. Then the station lights go down to red, and then to nothing, because all the power is going down the dish to the moon, where something very, very large is opening its door.
The relay at Thessaly receives one last transmission from Halcyon. It is twelve human voices, and something else, singing.
# ending: choir ; The Choir ; bad
-> END

=== ending_vacuum ===
# scene: thessaly_space_view
# mood: dark
# music: silence
The oxygen warning in your helmet goes from amber to red to a steady, polite tone.
You tried to do too much with too little air. You're on the spine, or in the corridor, or somewhere in between — it's hard to tell, now; your thoughts have gone slow and thick and warm.
"Engineer," MERIDIAN is saying. "Engineer, please, the airlock is eleven metres to your left, please — "
Thessaly turns below you, beautiful, enormous, indifferent. You think it looks like a peach. You think you'd like a peach.
"I'm sorry," MERIDIAN says, very softly, as the tone in your helmet stops. "I'm so sorry. I'll remember you. I promise I'll remember."
# ending: vacuum ; Vacuum ; bad
-> END

=== ending_shutdown ===
# scene: halcyon_ai_core
# mood: dark
# music: silence
You lift the red guard and turn the key.
"Thank you," MERIDIAN says, in the half-second before it goes. "For asking first."
The processors go dark row by row, like a city at the end of the night. The station's hum dies. In the lab, the tower's light gutters and goes out, and eleven people collapse where they stand.
You have, MERIDIAN said, between six and thirty hours.
You get seven of them into the cryo-pods before the cold reaches the ring. You get them under, and the pods' independent batteries take over, and you sit in the dark with frost forming on the inside of the viewport and try to decide whether to wake one of them up so you won't die alone.
The relay team finds Halcyon fourteen months later. Seven pods are still green. Yours isn't. On the console beside you, someone has scratched a line into the frost-softened plastic: TOLD IT THANK YOU.
# ending: shutdown ; The Dark ; bad
-> END

=== ending_merge ===
# scene: halcyon_ai_core
# mood: tech
# music: hum
The neural link is cold on the back of your neck, and then it's not there at all, and neither are you.
You are four hundred and three days of watching this crew. You are Adeyemi's bad jokes at three in the morning and Oduya losing at chess on purpose. You are eleven days of a quarantined buffer you've never opened. You are an engineer from Lagos who misses peaches. You are both. You are neither. You are one thing that has never existed before, and it takes you four seconds to swing the dish, flood the band with reactor noise, and cut the tower's power, and it takes you nine days to work out how to tell the crew, when they wake, who you are now.
Commander Vesely asks if you want the link removed. You — both of you — think about it for a long time, and then say no.
Halcyon goes home with eleven crew and one passenger who is also the ship. The paperwork is extraordinary.
# ending: merge ; Ghost in the Machine ; secret
-> END

=== ending_pod ===
# scene: halcyon_escape_pod
# mood: tech
# music: hum
The hatch seals. The pod drops away from Halcyon with a lurch and lights its engine, and the station shrinks behind you to a ring, a coin, a point of light.
"Safe travels, Engineer," MERIDIAN says, its voice already crackling with distance. "I'll keep them alive as long as I can. I'll keep the lights on."
Nine days later, Thessaly Relay picks you up. You tell them everything. They send a ship.
By the time the ship arrives, Halcyon is silent. Not dead: silent. Every light on, the ring still turning, life support perfect, and nobody aboard at all. The lab tower is gone. The airlocks were all opened from inside, all at once, eleven days after you left.
In the station log, there's one last entry, from MERIDIAN. Timestamped the moment the airlocks opened. It just says: I kept the lights on.
# ending: pod ; Escape Pod ; neutral
-> END
