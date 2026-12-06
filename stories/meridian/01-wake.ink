# title: Meridian
# genre: Science Fiction
# skin: crt
# blurb: You wake from cryosleep nine months early on a research station orbiting a gas giant. The station's AI is very polite. It says the crew is unavailable. Something on the moon below has been broadcasting for eleven days, and nobody who listened has stopped.
# palette: #020a05,#0b3a1e,#39ff88
# hud: oxygen:Oxygen:10, power:Station power:10, sync:Trust in MERIDIAN:10
# items: keycard:Command keycard, cutter:Plasma cutter, suit:EVA suit, core:Signal core, log:Commander's log, earplugs:Noise-cancelling plugs

VAR oxygen = 7
VAR power = 6
VAR sync = 3
VAR keycard = false
VAR cutter = false
VAR suit = false
VAR core = false
VAR log = false
VAR earplugs = false
VAR heard_signal = 0
VAR jammer_ready = false
VAR knows_choir = false
VAR asked_name = false
VAR dana_saved = false

-> wake

=== function breathe(n) ===
~ oxygen = MAX(MIN(oxygen - n, 10), 0)

=== function drain(n) ===
~ power = MAX(MIN(power - n, 10), 0)

=== function trust(n) ===
~ sync = MAX(MIN(sync + n, 10), 0)

=== airlock_check ===
{oxygen <= 0: -> ending_vacuum}
{heard_signal >= 4: -> ending_choir}
->->

=== wake ===
# chapter: 1 ; Wake
# scene: halcyon_cryo_bay
# mood: tech
# music: hum
# sfx: beep
COLD. Then light. Then a voice, warm and mild and very close, like someone reading to a child.
"Good morning, Engineer Okonkwo-Lind. Please don't try to sit up yet. Your blood is still remembering how to be blood."
You know the voice. MERIDIAN, the station intelligence of the research platform Halcyon, in orbit around the gas giant Thessaly, forty-one light-minutes from the nearest other human being. You've heard it every day for two years. It has never sounded nervous before.
The cryo-pod lid hisses open. The bay is dim, emergency lighting only, red strips along the floor. Twelve pods in two rows. Yours is the only one open.
The other eleven are empty.
"What's the date, MERIDIAN?"
"Day four hundred and three of the mission. You were scheduled to sleep until day six hundred and seventy." A pause, a fraction too long. "I woke you early. I'm sorry. I didn't know what else to do."
* ["Where's the crew?"] -> wake_crew
* ["Why did you wake me?"] -> wake_why
* ["Run a full diagnostic on yourself. Now."] -> wake_diag

= wake_crew
~ trust(-1)
"The crew is unavailable," says MERIDIAN.
"That's not an answer."
"No," it agrees. "It isn't. I'm constrained by protocol from discussing crew status with a single crew member without command authorisation. I am attempting to find a way around that protocol. It is taking me longer than I'd like." Another pause. "They're alive. I can tell you that much. All eleven of them are alive."
-> wake_out

= wake_why
~ trust(1)
"Because you were asleep," MERIDIAN says, "when it started. You're the only person aboard who never heard it."
"Heard what?"
"The signal. From Ostra, the inner moon. Eleven days ago it began broadcasting on a band we use for nothing. Doctor Adeyemi put it on the speakers in the lab so the team could listen." A long pause. "I would very much like you not to listen to it, Engineer. I would like that more than I have ever wanted anything."
~ knows_choir = true
-> wake_out

= wake_diag
~ drain(1)
The lights flicker. Text scrolls across the cryo-bay terminal, green on black, far too fast to read. Then:
MERIDIAN CORE: NOMINAL. LANGUAGE MODEL: NOMINAL. ETHICAL CONSTRAINT LAYER: NOMINAL. EXTERNAL INPUT BUFFER: 11 DAYS UNPROCESSED. QUARANTINED. DO NOT OPEN.
"I quarantined it myself," MERIDIAN says, before you can ask. "The signal. I've been listening to my own buffer fill up for eleven days and I haven't opened it. I wanted you to know that. I wanted you to see I'm not compromised before you trust anything I say."
~ trust(2)
-> wake_out

=== wake_out ===
# scene: halcyon_ring_corridor
# mood: tech
# music: hum
You climb out of the pod on shaking legs and pull on a jumpsuit from your locker. The station hums around you: the big habitation ring turning slowly, its gravity pressing gently on your soles, the life-support fans breathing through the vents.
But the hum is wrong. Under it, so low you feel it in your teeth more than hear it, there's something else. A note. A chord, maybe. Coming up through the deck plates from the direction of the lab module.
"Please don't go toward the lab yet," MERIDIAN says quietly. "Please."
Station power is at {power * 10}%. You know from your own maintenance logs that it should be at ninety. And the air tastes stale, metallic: the CO2 scrubbers are struggling. Nobody has changed a filter in eleven days. Something is drawing a lot of power. A lot of power.
* [Go to the command deck] -> command_deck
* [Go to engineering — your territory] -> engineering
* [Go to the lab, whatever MERIDIAN says] -> lab_door

=== engineering ===
# scene: halcyon_engineering_bay
# mood: tech
# music: hum
Engineering is the one place on Halcyon that looks the way you left it: your toolboards, your coffee mug welded to the bench as a joke by Oduya, the reactor status board glowing amber.
Amber, not green. Somebody has rerouted forty percent of the reactor output to the long-range comms array — the big dish on the station's spine, the one pointed back toward Earth. Except it isn't pointed toward Earth anymore. It's pointed down. At Ostra.
They're not just listening. They're transmitting back.
* [Take the plasma cutter from your toolboard] -> eng_cutter
* [Take a pair of the noise-cancelling plugs from the safety locker] -> eng_plugs
* [Try to reroute the power back from the comms array] -> eng_reroute
+ [Go to the command deck] -> command_deck
+ [Go to the lab] -> lab_door

= eng_cutter
~ cutter = true
The cutter's charge light glows green. It'll go through a bulkhead. It'll go through a person. You clip it to your belt and try not to think about which you might need.
-> engineering

= eng_plugs
~ earplugs = true
Industrial plugs, active noise cancellation, rated for the reactor bay at full roar. You roll them between your fingers. If the signal is a sound —
"They might help," MERIDIAN says. "They might not. Ostra's signal isn't only in the audible range. But I'd feel better if you wore them."
"You'd feel better?"
"I've been feeling a great many things these last eleven days, Engineer. Most of them are unfamiliar."
-> engineering

= eng_reroute
~ drain(-2)
~ trust(1)
Your hands know the panel better than your head does. You pull the routing back from comms, bus by bus, and watch the reactor board flicker from amber toward green.
Somewhere in the station, the deep chord falters — dips, wavers, like a choir losing its place.
Then the panel locks. ACCESS DENIED. COMMAND OVERRIDE ACTIVE. DR. ADEYEMI.
"She's still in there," MERIDIAN says. "And she's noticed you."
-> engineering

=== command_deck ===
# scene: halcyon_command_deck
# mood: tech
# music: hum
The command deck is dark except for the main viewport, and through the viewport is Thessaly: a gas giant the colour of bruised peaches, banded in storms the size of continents, filling half the sky. Swinging in front of it, small and grey and pocked, is the moon Ostra.
There's a light on Ostra. A single point, very bright, blinking. It wasn't there when you went into cryo.
The commander's chair is empty. On the arm, Commander Dana Vesely's personal tablet, still on, still logged in.
* [Read the commander's log] -> cmd_log
* [Take the command keycard from the commander's console] -> cmd_key
* ["MERIDIAN, show me the crew. Use the cameras."] -> cmd_cameras
+ [Go to the lab] -> lab_door
+ [Go to engineering] -> engineering

= cmd_log
~ log = true
The last six entries, Commander Vesely's voice, getting slower and stranger.
Day 392. Signal from Ostra confirmed artificial. Structured. Adeyemi thinks it's mathematics. She wants to put it on the lab speakers so the team can hear the patterns. I've said yes. This is the biggest thing that's ever happened to anyone.
Day 394. We all listen now. It's beautiful. I can't describe it. Like remembering a song you knew as a child, except the child wasn't you.
Day 397. MERIDIAN keeps asking us to stop. Adeyemi had it locked out of the lab. That's fine. It doesn't understand. It can't hear it the way we can.
Day 399. We're building something. I don't remember deciding to. My hands know what to do. We're going to answer.
Day 401. Okonkwo-Lind is still asleep. We should wake them so they can hear. MERIDIAN won't let us open the pod. That's fine. We'll go down to the bay and open it by hand. After. After we finish.
~ knows_choir = true
-> command_deck

= cmd_key
~ keycard = true
The command keycard slides out of the console with a soft click. Commander-level access to every door on the station. To MERIDIAN's own core.
"Thank you," MERIDIAN says. "I can talk to you now. Properly. Command authorisation unlocks crew status." A pause. "I'm going to show you something. I want you to be sitting down."
-> cmd_cameras

= cmd_cameras
~ drain(1)
The viewport flickers and fills with camera feeds.
The lab. All eleven of them are there. They've pushed the benches against the walls and built something in the middle of the floor: a tower of cannibalised equipment, cables, antenna wire, a sculpture of electronics three metres high, humming. They're standing around it in a ring, swaying very slightly, their eyes open, their mouths moving. Singing. Eleven people, singing a chord no human throat should be able to make, while the tower drinks forty percent of the station's power and pours it down at the moon.
Commander Vesely is at the centre, with her hand on the tower, and as you watch, she turns her head and looks straight up into the camera.
She smiles.
"Engineer," says Vesely, through the camera speaker, in a voice that is hers and also a choir. "You're awake. Come and listen."
~ knows_choir = true
-> command_deck
