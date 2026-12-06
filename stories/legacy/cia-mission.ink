# title: CIA Mission
# genre: Spy
# skin: noir
# blurb: A classic short from the original 2025 collection.

-> s0

=== s0 ===
# scene: city_0
You’re Agent Alex Carter, top CIA operative. A rogue faction has stolen a deadly bioweapon. Do you accept the mission?
+ [Accept mission] -> s1
+ [Decline] -> s2

=== s1 ===
# scene: city_1
You accept. Intel says the group is in Berlin. Do you go undercover or enter guns blazing?
+ [Undercover] -> s3
+ [Guns blazing] -> s4

=== s2 ===
# scene: city_2
You decline. A week later, the bioweapon is released. Millions perish. Game over.
# ending: e2 ; You decline ; neutral
-> END

=== s3 ===
# scene: city_3
As a diplomat, you attend a gala. You spot a known arms dealer. Do you confront or follow?
+ [Confront] -> s5
+ [Follow] -> s6

=== s4 ===
# scene: city_4
You storm the warehouse. It’s a trap. You're ambushed. Do you surrender or fight?
+ [Surrender] -> s7
+ [Fight] -> s8

=== s5 ===
# scene: city_5
The arms dealer escapes and alerts the rogue faction. You’re now a target.
+ [Go into hiding] -> s9
+ [Confront HQ] -> s10

=== s6 ===
# scene: city_0
Following him leads you to a secret facility. Do you enter or wait for backup?
+ [Enter alone] -> s11
+ [Call for backup] -> s12

=== s7 ===
# scene: city_1
You're captured and interrogated. Game over.
# ending: e7 ; You're captured and interrogated ; neutral
-> END

=== s8 ===
# scene: city_2
You fight bravely but are overwhelmed. Game over.
# ending: e8 ; You fight bravely but are overwhelmed ; neutral
-> END

=== s9 ===
# scene: city_3
You hide out in Prague and plan a new strategy.
+ [Hack their systems] -> s13
+ [Intercept a courier] -> s14

=== s10 ===
# scene: city_4
HQ sends a rescue team, but it’s compromised. Trust is broken.
# ending: e10 ; HQ sends a rescue team, but it’s compromised ; neutral
-> END

=== s11 ===
# scene: city_5
You sneak in and find the bioweapon. A timer is ticking!
+ [Disarm bomb] -> s15
+ [Call in bomb squad] -> s16

=== s12 ===
# scene: city_0
Backup arrives but the facility self-destructs. You barely escape.
+ [Go dark] -> s17
+ [Regroup at HQ] -> s18

=== s13 ===
# scene: city_1
You hack into their systems and uncover a mole in the CIA.
+ [Expose mole] -> s19
+ [Use mole to feed false info] -> s20

=== s14 ===
# scene: city_2
The courier has documents revealing a second bomb. Do you destroy or relocate it?
+ [Destroy] -> s21
+ [Relocate] -> s22

=== s15 ===
# scene: city_3
You disarm the bomb successfully, saving thousands.
+ [Report success] -> s23
+ [Investigate further] -> s24

=== s16 ===
# scene: city_4
The bomb squad fails. Explosion levels the block. Game over.
# ending: e16 ; The bomb squad fails ; neutral
-> END

=== s17 ===
# scene: city_5
You vanish and operate off-grid as a rogue operative.
+ [Form a team] -> s25
+ [Work solo] -> s26

=== s18 ===
# scene: city_0
Back at HQ, you're questioned heavily. Trust is fading.
+ [Resign] -> s27
+ [Prove loyalty] -> s28

=== s19 ===
# scene: city_1
The mole is exposed. Internal chaos erupts.
+ [Take control] -> s29
+ [Stay low] -> s30

=== s20 ===
# scene: city_2
Feeding false info leads to the rogue faction's base.
+ [Assault base] -> s31
+ [Sabotage systems] -> s32

=== s21 ===
# scene: city_3
You destroy the second bomb and become a national hero.
# ending: e21 ; You destroy the second bomb and become a nationa ; neutral
-> END

=== s22 ===
# scene: city_4
Mission ends. You're awarded a medal of honor.
# ending: e22 ; Mission ends ; neutral
-> END

=== s23 ===
# scene: city_5
You find clues pointing to a government cover-up.
+ [Expose it] -> s33
+ [Bury it] -> s34

=== s24 ===
# scene: city_0
You form a black ops team to combat threats silently.
# ending: e24 ; You form a black ops team to combat threats sile ; neutral
-> END

=== s25 ===
# scene: city_1
Working solo, you become a legend in the spy world.
# ending: e25 ; Working solo, you become a legend in the spy wor ; neutral
-> END

=== s26 ===
# scene: city_2
You resign quietly. A peaceful life begins.
# ending: e26 ; You resign quietly ; neutral
-> END

=== s27 ===
# scene: city_3
You prove your loyalty and are reinstated at higher rank.
# ending: e27 ; You prove your loyalty and are reinstated at hig ; neutral
-> END

=== s28 ===
# scene: city_4
You take control and restructure the agency.
# ending: e28 ; You take control and restructure the agency ; neutral
-> END

=== s29 ===
# scene: city_5
You stay low, working as a ghost agent.
# ending: e29 ; You stay low, working as a ghost agent ; neutral
-> END

=== s30 ===
# scene: city_0
You launch a full assault and capture their leader.
# ending: e30 ; You launch a full assault and capture their lead ; neutral
-> END

=== s31 ===
# scene: city_1
You sabotage their weapons, ending the threat silently.
# ending: e31 ; You sabotage their weapons, ending the threat si ; neutral
-> END

=== s32 ===
# scene: city_2
The cover-up is exposed. Political chaos ensues.
# ending: e32 ; The cover-up is exposed ; neutral
-> END

=== s33 ===
# scene: city_3
You bury it. The world remains safe—for now.
# ending: e33 ; You bury it ; neutral
-> END

=== s34 ===
# scene: city_4
You bury it. The cover-up holds, your career thrives, and on quiet nights you wonder what the truth would have cost.
# ending: e34 ; You bury it ; neutral
-> END

