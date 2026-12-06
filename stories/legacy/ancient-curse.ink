# title: Ancient Curse
# genre: Adventure
# skin: parchment
# blurb: A classic short from the original 2025 collection.

-> s0

=== s0 ===
# scene: temple_0
You’re an archaeologist exploring a newly discovered pyramid. Do you enter through the main gate or a hidden tunnel?
+ [Main gate] -> s1
+ [Hidden tunnel] -> s2

=== s1 ===
# scene: temple_1
You trigger a trap and are impaled by spears. Game over.
# ending: e1 ; You trigger a trap and are impaled by spears ; neutral
-> END

=== s2 ===
# scene: temple_2
The tunnel leads to a burial chamber. You find an amulet. Do you take it or leave it?
+ [Take it] -> s3
+ [Leave it] -> s4

=== s3 ===
# scene: temple_3
You take the amulet. Whispers surround you. Do you keep moving or investigate the sounds?
+ [Keep moving] -> s5
+ [Investigate] -> s6

=== s4 ===
# scene: temple_4
You leave it. The air suddenly grows cold. Do you run or light a torch?
+ [Run] -> s7
+ [Light torch] -> s8

=== s5 ===
# scene: temple_5
You reach a staircase leading deeper. Do you descend or rest?
+ [Descend] -> s9
+ [Rest] -> s10

=== s6 ===
# scene: temple_0
You find a sarcophagus. It creaks open. Do you flee or open it fully?
+ [Flee] -> s11
+ [Open it] -> s12

=== s7 ===
# scene: temple_1
Running triggers a collapse. You’re trapped forever.
# ending: e7 ; Running triggers a collapse ; neutral
-> END

=== s8 ===
# scene: temple_2
With the torch lit, you reveal hieroglyphs hinting at a curse. Do you read them or move on?
+ [Read] -> s13
+ [Move on] -> s14

=== s9 ===
# scene: temple_3
Descending leads to an ancient chamber filled with gold.
+ [Take gold] -> s15
+ [Ignore and search deeper] -> s16

=== s10 ===
# scene: temple_4
While resting, you’re surrounded by scarabs. Game over.
# ending: e10 ; While resting, you’re surrounded by scarabs ; neutral
-> END

=== s11 ===
# scene: temple_5
You escape safely, but the amulet haunts your dreams.
# ending: e11 ; You escape safely, but the amulet haunts your dr ; neutral
-> END

=== s12 ===
# scene: temple_0
Inside is a mummy with a map. Do you follow it or destroy it?
+ [Follow map] -> s17
+ [Destroy map] -> s18

=== s13 ===
# scene: temple_1
Reading the curse binds your soul to the tomb. Game over.
# ending: e13 ; Reading the curse binds your soul to the tomb ; neutral
-> END

=== s14 ===
# scene: temple_2
You avoid the curse and continue deeper. A puzzle door blocks your path.
+ [Solve puzzle] -> s19
+ [Break door] -> s20

=== s15 ===
# scene: temple_3
Taking gold angers the gods. The chamber collapses. Game over.
# ending: e15 ; Taking gold angers the gods ; neutral
-> END

=== s16 ===
# scene: temple_4
You discover a hidden scroll predicting your arrival.
+ [Read it] -> s21
+ [Burn it] -> s22

=== s17 ===
# scene: temple_5
The map leads to a forgotten priest's tomb.
+ [Enter tomb] -> s23
+ [Avoid it] -> s24

=== s18 ===
# scene: temple_0
The map was cursed. You fall into madness. Game over.
# ending: e18 ; The map was cursed ; neutral
-> END

=== s19 ===
# scene: temple_1
Puzzle solved. A secret passage opens.
+ [Enter] -> s25
+ [Mark it and return] -> s26

=== s20 ===
# scene: temple_2
You break the door, triggering darts. You're wounded.
+ [Treat wounds] -> s27
+ [Keep going] -> s28

=== s21 ===
# scene: temple_3
The scroll contains your name. Fate is watching.
+ [Destroy it] -> s29
+ [Keep it] -> s30

=== s22 ===
# scene: temple_4
The scroll was binding your soul. You vanish into dust.
# ending: e22 ; The scroll was binding your soul ; neutral
-> END

=== s23 ===
# scene: temple_5
The priest's tomb contains a resurrection ritual.
+ [Perform it] -> s31
+ [Seal it forever] -> s32

=== s24 ===
# scene: temple_0
You avoid the tomb and survive but live with regret.
# ending: e24 ; You avoid the tomb and survive but live with reg ; neutral
-> END

=== s25 ===
# scene: temple_1
Inside the secret passage is a relic of immense power.
+ [Take relic] -> s33
+ [Seal passage] -> s34

=== s26 ===
# scene: temple_2
You mark the passage and report to historians.
# ending: e26 ; You mark the passage and report to historians ; neutral
-> END

=== s27 ===
# scene: temple_3
You treat your wounds and recover.
+ [Rest more] -> s35
+ [Continue] -> s36

=== s28 ===
# scene: temple_4
You push through pain and reach the final chamber.
+ [Enter] -> s37
+ [Rest first] -> s38

=== s29 ===
# scene: temple_5
You destroy the scroll and feel your destiny shift.
# ending: e29 ; You destroy the scroll and feel your destiny shi ; neutral
-> END

=== s30 ===
# scene: temple_0
Keeping the scroll, you become its guardian.
# ending: e30 ; Keeping the scroll, you become its guardian ; neutral
-> END

=== s31 ===
# scene: temple_1
The ritual awakens an undead army. Game over.
# ending: e31 ; The ritual awakens an undead army ; neutral
-> END

=== s32 ===
# scene: temple_2
You seal it and the world is saved from doom.
# ending: e32 ; You seal it and the world is saved from doom ; neutral
-> END

=== s33 ===
# scene: temple_3
Taking the relic grants immortality, but you’re cursed to never leave.
# ending: e33 ; Taking the relic grants immortality, but you’re ; neutral
-> END

=== s34 ===
# scene: temple_4
You seal the passage. The world remains safe.
# ending: e34 ; You seal the passage ; neutral
-> END

=== s35 ===
# scene: temple_5
You rest and leave the pyramid alive.
# ending: e35 ; You rest and leave the pyramid alive ; neutral
-> END

=== s36 ===
# scene: temple_0
You reach a grand throne room guarded by spirits.
+ [Negotiate] -> s39
+ [Fight] -> s40

=== s37 ===
# scene: temple_1
You rest and dream of ancient gods calling your name.
# ending: e37 ; You rest and dream of ancient gods calling your ; neutral
-> END

=== s38 ===
# scene: temple_2
The spirits accept your plea. You are crowned guardian of the tomb.
# ending: e38 ; The spirits accept your plea ; neutral
-> END

=== s39 ===
# scene: temple_3
You fight bravely but perish. The curse lives on.
# ending: e39 ; You fight bravely but perish ; neutral
-> END

=== s40 ===
# scene: temple_4
You draw steel. Your blade passes through the spirits like mist; theirs do not pass through you. The throne room gains one more guardian.
# ending: e40 ; You draw steel ; neutral
-> END

