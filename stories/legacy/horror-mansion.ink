# title: Horror Mansion
# genre: Horror
# skin: footage
# blurb: A classic short from the original 2025 collection.

-> s0

=== s0 ===
# scene: mansion_0
You enter the Hollow House, a mansion abandoned for decades. Do you go upstairs or into the basement?
+ [Upstairs] -> s1
+ [Basement] -> s2

=== s1 ===
# scene: mansion_1
A ghost drags you into the shadows of the upper floor. You're never seen again.
# ending: e1 ; A ghost drags you into the shadows of the upper ; neutral
-> END

=== s2 ===
# scene: mansion_2
The basement is cold and damp. You find a strange old key on a table. Do you take it or leave it?
+ [Take the key] -> s3
+ [Leave the key] -> s4

=== s3 ===
# scene: mansion_3
You take the key. A whisper echoes: “The attic holds the truth.”
+ [Find the attic] -> s5
+ [Ignore the whisper] -> s6

=== s4 ===
# scene: mansion_4
You leave the key. A hidden door slams shut behind you, trapping you forever in the dark.
# ending: e4 ; You leave the key ; neutral
-> END

=== s5 ===
# scene: mansion_5
You find stairs leading to the attic, but hear scratching behind the walls. Do you press on or investigate the sound?
+ [Press on] -> s7
+ [Investigate the sound] -> s8

=== s6 ===
# scene: mansion_0
You ignore the whisper and suddenly feel freezing fingers on your neck. Everything fades to black.
# ending: e6 ; You ignore the whisper and suddenly feel freezin ; neutral
-> END

=== s7 ===
# scene: mansion_1
You enter the attic. A dusty mirror stands at its center. Your reflection moves on its own.
+ [Touch the mirror] -> s9
+ [Look away] -> s10

=== s8 ===
# scene: mansion_2
You peel open the wall. Inside is a hidden room with a child's drawing and the word: 'HELP'.
+ [Take the drawing] -> s11
+ [Back away] -> s12

=== s9 ===
# scene: mansion_3
Your hand is pulled into the mirror. You're now the trapped reflection, screaming silently forever.
# ending: e9 ; Your hand is pulled into the mirror ; neutral
-> END

=== s10 ===
# scene: mansion_4
You look away just in time. The mirror cracks, revealing a compartment inside the frame.
+ [Open the compartment] -> s13
+ [Leave it alone] -> s14

=== s11 ===
# scene: mansion_5
You take the drawing. A whisper says: 'She remembers now.'
+ [Call out to her] -> s15
+ [Burn the drawing] -> s16

=== s12 ===
# scene: mansion_0
You back away, but now footsteps follow you wherever you go.
+ [Run upstairs] -> s1
+ [Hide in a closet] -> s17

=== s13 ===
# scene: mansion_1
Inside the mirror frame is a rusted locket and a page from a diary.
+ [Read the diary page] -> s18
+ [Put on the locket] -> s19

=== s14 ===
# scene: mansion_2
You leave it alone. A shadow knocks over the mirror. It shatters and something escapes.
# ending: e14 ; You leave it alone ; neutral
-> END

=== s15 ===
# scene: mansion_3
You call out: 'Who are you?' A child's voice answers: 'The house remembers.'
+ [Ask for help] -> s20
+ [Demand to leave] -> s21

=== s16 ===
# scene: mansion_4
You burn the drawing. A scream echoes and blood drips from the ceiling.
# ending: e16 ; You burn the drawing ; neutral
-> END

=== s17 ===
# scene: mansion_5
You hide in the closet. Something is already inside. You never come out.
# ending: e17 ; You hide in the closet ; neutral
-> END

=== s18 ===
# scene: mansion_0
The diary says: 'Only the relic in the cellar can end this.'
+ [Head to the cellar] -> s22
+ [Search attic more] -> s23

=== s19 ===
# scene: mansion_1
You wear the locket. You hear crying and a cold wind circles you. You are marked.
+ [Remove the locket] -> s24
+ [Keep wearing it] -> s25

=== s20 ===
# scene: mansion_2
You ask for help. A hidden panel opens in the floor. Stairs descend into darkness.
+ [Go down] -> s26
+ [Close it] -> s27

=== s21 ===
# scene: mansion_3
You demand to leave. A door opens... but it leads back into the same room.
+ [Keep walking] -> s28
+ [Scream] -> s29

=== s22 ===
# scene: mansion_4
You enter the cellar. It smells like death. A pedestal holds the relic.
+ [Take relic] -> s30
+ [Destroy it] -> s31

=== s23 ===
# scene: mansion_5
You find a diary entry saying: 'She hides in reflections. Avoid mirrors.'
+ [Break every mirror] -> s32
+ [Cover mirrors with cloth] -> s33

=== s24 ===
# scene: mansion_0
You remove the locket. The crying stops. But a clawed hand scratches your neck.
# ending: e24 ; You remove the locket ; neutral
-> END

=== s25 ===
# scene: mansion_1
You keep wearing it. You now see the ghosts clearly. They beckon you toward the truth.
+ [Follow them] -> s34
+ [Run] -> s35

=== s26 ===
# scene: mansion_2
You descend into the floor. A room of mirrors surrounds you. One version of you smiles back.
+ [Talk to your reflection] -> s36
+ [Shatter a mirror] -> s37

=== s27 ===
# scene: mansion_3
You close the panel. It slams itself open again. The house won’t let you choose.
+ [Jump down] -> s26

=== s28 ===
# scene: mansion_4
You walk endlessly. Every hallway leads back to where you started. You’re trapped in time.
# ending: e28 ; You walk endlessly ; neutral
-> END

=== s29 ===
# scene: mansion_5
You scream. A dozen voices scream back in chorus. Then silence.
# ending: e29 ; You scream ; neutral
-> END

=== s30 ===
# scene: mansion_0
You take the relic. Spirits howl. You feel cursed but powerful.
+ [Use power] -> s38
+ [Drop relic] -> s39

=== s31 ===
# scene: mansion_1
You destroy the relic. The mansion shakes. Screams fade. Light pours in. It's over.
# ending: e31 ; You destroy the relic ; neutral
-> END

=== s32 ===
# scene: mansion_2
You smash every mirror. With each, a whisper dies. The curse weakens.
+ [Keep smashing] -> s40
+ [Rest] -> s41

=== s33 ===
# scene: mansion_3
You cover the mirrors. Whispers stop. But now the cloth moves on its own.
# ending: e33 ; You cover the mirrors ; neutral
-> END

=== s34 ===
# scene: mansion_4
You follow the ghosts. They lead you to a hidden grave beneath the house.
+ [Dig it up] -> s42
+ [Say a prayer] -> s43

=== s35 ===
# scene: mansion_5
You run. The ghosts chase. You fall through the floor and vanish forever.
# ending: e35 ; You run ; neutral
-> END

=== s36 ===
# scene: mansion_0
Your reflection speaks: 'Only one of us may live.'
+ [Trade places] -> s44
+ [Fight] -> s45

=== s37 ===
# scene: mansion_1
You shatter a mirror. Blood pours out. A shadow screams.
# ending: e37 ; You shatter a mirror ; neutral
-> END

=== s38 ===
# scene: mansion_2
You unleash the relic's power. You become a dark spirit bound to the house.
# ending: e38 ; You unleash the relic's power ; neutral
-> END

=== s39 ===
# scene: mansion_3
You drop the relic. The spirits consume you for wasting their last hope.
# ending: e39 ; You drop the relic ; neutral
-> END

=== s40 ===
# scene: mansion_4
You keep smashing until the final whisper fades. The house sighs... and dies.
# ending: e40 ; You keep smashing until the final whisper fades ; neutral
-> END

=== s41 ===
# scene: mansion_5
You rest. In your sleep, the mirror reflects someone else watching you.
# ending: e41 ; You rest ; neutral
-> END

=== s42 ===
# scene: mansion_0
You dig up the grave. It's your own body. You've been dead all along.
# ending: e42 ; You dig up the grave ; neutral
-> END

=== s43 ===
# scene: mansion_1
You say a prayer. The house weeps and releases all trapped souls, including you.
# ending: e43 ; You say a prayer ; neutral
-> END

=== s44 ===
# scene: mansion_2
You trade places. You're free, but someone else is trapped in your body.
# ending: e44 ; You trade places ; neutral
-> END

=== s45 ===
# scene: mansion_3
You fight your reflection. It wins. You're forgotten by the world.
# ending: e45 ; You fight your reflection ; neutral
-> END

