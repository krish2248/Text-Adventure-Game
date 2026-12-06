# title: Dungeon Crawl
# genre: Fantasy
# skin: parchment
# blurb: A classic short from the original 2025 collection.

-> s0

=== s0 ===
# scene: dungeon_0
You stand at the entrance of the infamous Forgotten Dungeon. Two corridors stretch before you: one to the left, the other right.
+ [Go left] -> s1
+ [Go right] -> s2

=== s1 ===
# scene: dungeon_1
You step onto a hidden plate — a spike trap is triggered! You fall. Game over.
# ending: e1 ; You step onto a hidden plate — a spike trap is t ; neutral
-> END

=== s2 ===
# scene: dungeon_2
The corridor opens into a dusty chamber with a treasure chest. Do you open it or inspect it first?
+ [Open it immediately] -> s3
+ [Inspect for traps] -> s4

=== s3 ===
# scene: dungeon_3
You open the chest and an explosion spell triggers. You're blown back — unconscious. Game over.
# ending: e3 ; You open the chest and an explosion spell trigge ; neutral
-> END

=== s4 ===
# scene: dungeon_4
You disarm a trap and open the chest safely. Inside is gold and a map with cryptic runes.
+ [Follow the map] -> s5
+ [Pocket the gold and leave] -> s6

=== s5 ===
# scene: dungeon_5
The map leads deeper into the dungeon. You reach a fork marked 'Trial of Strength' and 'Trial of Wit'.
+ [Trial of Strength] -> s7
+ [Trial of Wit] -> s8

=== s6 ===
# scene: dungeon_0
You exit the dungeon, richer and wiser — but you'll always wonder what was beyond the map.
# ending: e6 ; You exit the dungeon, richer and wiser — but you ; neutral
-> END

=== s7 ===
# scene: dungeon_1
You enter a chamber with a giant stone golem. Fight or flee?
+ [Fight] -> s9
+ [Flee] -> s10

=== s8 ===
# scene: dungeon_2
You enter a room of shifting tiles and riddles. A voice echoes: 'Only truth unlocks the way.'
+ [Answer riddle] -> s11
+ [Search for secret doors] -> s12

=== s9 ===
# scene: dungeon_3
You defeat the golem with brute strength. Behind it is a golden door.
+ [Open the golden door] -> s13

=== s10 ===
# scene: dungeon_4
You flee but get lost in a maze of mirrors. Eventually, you collapse from thirst. Game over.
# ending: e10 ; You flee but get lost in a maze of mirrors ; neutral
-> END

=== s11 ===
# scene: dungeon_5
'I speak without a mouth and hear without ears. I have no body, but I come alive with wind.'
+ [Answer: Echo] -> s14
+ [Answer: Ghost] -> s15

=== s12 ===
# scene: dungeon_0
You find a secret passage leading to a dark library of forbidden tomes.
+ [Read a tome] -> s16
+ [Ignore and move on] -> s17

=== s13 ===
# scene: dungeon_1
The golden door reveals a vault of ancient artifacts. Do you take the jeweled crown?
+ [Take the crown] -> s18
+ [Leave it alone] -> s19

=== s14 ===
# scene: dungeon_2
You solve the riddle. A hidden wall slides open.
+ [Enter the passage] -> s20

=== s15 ===
# scene: dungeon_3
Wrong answer! The floor collapses beneath you. Game over.
# ending: e15 ; Wrong answer ; neutral
-> END

=== s16 ===
# scene: dungeon_4
The tome curses you with madness. You laugh as the dungeon swallows you whole.
# ending: e16 ; The tome curses you with madness ; neutral
-> END

=== s17 ===
# scene: dungeon_5
You exit the library safely and feel a sense of ancient knowledge pass through you.
+ [Press forward] -> s21

=== s18 ===
# scene: dungeon_0
The crown is cursed. Shadows bind you to the throne. You become the next dungeon guardian.
# ending: e18 ; The crown is cursed ; neutral
-> END

=== s19 ===
# scene: dungeon_1
You resist temptation and leave with your life. The vault seals behind you.
# ending: e19 ; You resist temptation and leave with your life ; neutral
-> END

=== s20 ===
# scene: dungeon_2
You enter a crystal cavern. At the center is a pedestal with a glowing orb.
+ [Touch the orb] -> s22
+ [Observe first] -> s23

=== s21 ===
# scene: dungeon_3
The orb grants you the ability to see hidden paths. You now see hidden doorways all around.
+ [Take a hidden path] -> s24

=== s22 ===
# scene: dungeon_4
You notice runes on the orb and avoid touching it. A shadow slips past you.
+ [Follow the shadow] -> s25

=== s23 ===
# scene: dungeon_5
The path leads to a room with a glowing portal. Do you enter it or destroy it?
+ [Enter portal] -> s26
+ [Destroy portal] -> s27

=== s24 ===
# scene: dungeon_0
You follow the shadow into a crypt. It speaks: 'Free me, or suffer my fate.'
+ [Free the spirit] -> s28
+ [Leave it trapped] -> s29

=== s25 ===
# scene: dungeon_1
You step into another dimension of floating ruins. Do you explore or find a way home?
+ [Explore further] -> s30
+ [Search for a way back] -> s31

=== s26 ===
# scene: dungeon_2
You destroy the portal — a thousand shrieking voices cry out. You’re marked by the void.
# ending: e26 ; You destroy the portal — a thousand shrieking vo ; neutral
-> END

=== s27 ===
# scene: dungeon_3
The spirit blesses you with insight and shows you a secret treasure vault.
+ [Enter vault] -> s32

=== s28 ===
# scene: dungeon_4
You leave it trapped, and a curse slowly begins to drain your vitality.
# ending: e28 ; You leave it trapped, and a curse slowly begins ; neutral
-> END

=== s29 ===
# scene: dungeon_5
You float among ruins and find a crystal blade untouched by time. Wield it or leave it?
+ [Wield the blade] -> s33
+ [Leave it] -> s34

=== s30 ===
# scene: dungeon_0
You find a runestone that teleports you back to the dungeon, wiser and stronger.
# ending: e30 ; You find a runestone that teleports you back to ; neutral
-> END

=== s31 ===
# scene: dungeon_1
The vault is full of enchanted relics. Do you take one or all?
+ [Take one] -> s35
+ [Take all] -> s36

=== s32 ===
# scene: dungeon_2
The blade bonds to your soul. You become the guardian of the outer dimension.
# ending: e32 ; The blade bonds to your soul ; neutral
-> END

=== s33 ===
# scene: dungeon_3
You respect its power and move on. You feel the universe silently thank you.
# ending: e33 ; You respect its power and move on ; neutral
-> END

=== s34 ===
# scene: dungeon_4
You take a single relic — a ring of wisdom. It protects you from the dungeon's illusions.
+ [Continue journey] -> s37

=== s35 ===
# scene: dungeon_5
Greed overwhelms you. The vault collapses into darkness with you inside.
# ending: e35 ; Greed overwhelms you ; neutral
-> END

=== s36 ===
# scene: dungeon_0
You arrive at the Heart of the Dungeon — a sentient crystal pulsing with ancient energy.
+ [Touch it] -> s38
+ [Speak to it] -> s39

=== s37 ===
# scene: dungeon_1
It consumes your essence. You become one with the dungeon forever.
# ending: e37 ; It consumes your essence ; neutral
-> END

=== s38 ===
# scene: dungeon_2
It speaks back: 'You have walked the paths and passed the trials. Ask one wish.'
+ [Wish for power] -> s40
+ [Wish for freedom] -> s41

=== s39 ===
# scene: dungeon_3
You become a demigod, feared and revered, trapped between realms.
# ending: e39 ; You become a demigod, feared and revered, trappe ; neutral
-> END

=== s40 ===
# scene: dungeon_4
The dungeon collapses. You awaken in a field, free and at peace.
# ending: e40 ; The dungeon collapses ; neutral
-> END

=== s41 ===
# scene: dungeon_5
You wish for freedom. The voice is quiet for a long time, then the stone around you thins like morning fog. You walk out of the mountain with nothing but your life — and it is enough.
# ending: e41 ; You wish for freedom ; neutral
-> END

