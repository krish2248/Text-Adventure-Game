# title: Medieval Fantasy
# genre: Fantasy
# skin: parchment
# blurb: A classic short from the original 2025 collection.

-> s0

=== s0 ===
# scene: castle_0
You are Sir Kael, a knight of Eldoria. A dragon scorches the southern plains. Do you fight it alone or seek aid from the ancient wizard Maldrin?
+ [Fight the dragon alone] -> s1
+ [Seek Maldrin the wizard] -> s2

=== s1 ===
# scene: castle_1
You bravely battle the dragon but perish in its flames. Songs are sung of your courage.
# ending: e1 ; You bravely battle the dragon but perish in its ; neutral
-> END

=== s2 ===
# scene: castle_2
Maldrin grants you a choice: a magical sword or knowledge of an ancient dragon-weakening ritual.
+ [Take the magical sword] -> s3
+ [Learn the ancient ritual] -> s4
+ [Ask Maldrin why he knows so much about dragons] -> s31

=== s3 ===
# scene: castle_3
With the magical sword, you slay the dragon. The people hail you as a hero. Do you return home or seek new threats?
+ [Return home] -> s5
+ [Seek new threats] -> s6
+ [Listen to the sword's whisper] -> s34

=== s4 ===
# scene: castle_4
The ritual requires rare herbs from the haunted forests of Myrr. Do you venture there or find someone else to retrieve them?
+ [Enter the haunted forest] -> s7
+ [Hire a local herbalist] -> s8

=== s5 ===
# scene: castle_5
You retire in peace, telling tales of your glory to your children.
# ending: e5 ; You retire in peace, telling tales of your glory ; neutral
-> END

=== s6 ===
# scene: castle_0
You slay a necromancer threatening the north. Your legend grows.
+ [Build a guild of adventurers] -> s9
+ [Journey alone into the forbidden lands] -> s10

=== s7 ===
# scene: castle_1
In the forest, you’re attacked by spirits. Do you use fire or try to speak to them?
+ [Use fire] -> s11
+ [Speak to the spirits] -> s12

=== s8 ===
# scene: castle_2
The herbalist is kidnapped by bandits. Do you pay their ransom or rescue him?
+ [Pay ransom] -> s13
+ [Rescue him] -> s14

=== s9 ===
# scene: castle_3
You form the Silver Blades guild. Do you recruit only knights or all who seek justice?
+ [Only knights] -> s15
+ [All who seek justice] -> s16

=== s10 ===
# scene: castle_4
In the forbidden lands, you find an ancient artifact. It calls to you. Do you claim it or bury it?
+ [Claim it] -> s17
+ [Bury it] -> s18
+ [Step through the shimmering rift instead] -> s25

=== s11 ===
# scene: castle_5
The fire enrages the spirits. You barely escape with your life.
# ending: e11 ; The fire enrages the spirits ; neutral
-> END

=== s12 ===
# scene: castle_0
The spirits reveal the forest's curse and bless your quest. You retrieve the herbs.
+ [Perform the ritual] -> s19
+ [Follow the will-o’-wisps deeper into the wood] -> s28

=== s13 ===
# scene: castle_1
The ransom is paid, but the bandits flee. The ritual fails without the right herbs.
# ending: e13 ; The ransom is paid, but the bandits flee ; neutral
-> END

=== s14 ===
# scene: castle_2
You rescue him and recover the herbs. He joins you as a loyal companion.
+ [Perform the ritual] -> s19
+ [Ask the child who has been following you who she is] -> s37

=== s15 ===
# scene: castle_3
Your guild is strong but narrow in skill. When orcs invade, you lack magic and fall.
# ending: e15 ; Your guild is strong but narrow in skill ; neutral
-> END

=== s16 ===
# scene: castle_4
Your diverse guild stops wars and unites factions. You are named High Warden of the Realm.
# ending: e16 ; Your diverse guild stops wars and unites faction ; neutral
-> END

=== s17 ===
# scene: castle_5
The artifact corrupts your mind. You become a dark sorcerer, feared across lands.
# ending: e17 ; The artifact corrupts your mind ; neutral
-> END

=== s18 ===
# scene: castle_0
You bury it, resisting temptation. A celestial grants you a boon for your strength.
+ [Accept the boon] -> s20

=== s19 ===
# scene: castle_1
The ritual weakens the dragon. With Maldrin's help, you defeat it. The people want you as king.
+ [Accept the crown] -> s21
+ [Decline and disappear] -> s22

=== s20 ===
# scene: castle_2
The celestial grants you the ability to heal others with touch. You become a wandering savior.
# ending: e20 ; The celestial grants you the ability to heal oth ; neutral
-> END

=== s21 ===
# scene: castle_3
As king, you face a famine and foreign invasion. Do you focus on diplomacy or military strength?
+ [Diplomacy] -> s23
+ [Military strength] -> s24

=== s22 ===
# scene: castle_4
You vanish into legend. Some say you became one with the wind.
# ending: e22 ; You vanish into legend ; neutral
-> END

=== s23 ===
# scene: castle_5
Diplomacy prevails. You secure allies, and the realm prospers.
# ending: e23 ; Diplomacy prevails ; neutral
-> END

=== s24 ===
# scene: castle_0
You repel the invaders but at great cost. The people mourn the loss of culture and peace.
# ending: e24 ; You repel the invaders but at great cost ; neutral
-> END

=== s25 ===
# scene: castle_1
You awaken in a strange future where dragons rule. Do you fight or blend in as a servant?
+ [Fight the dragon overlords] -> s26
+ [Blend in] -> s27

=== s26 ===
# scene: castle_2
You lead a resistance in the future and free the enslaved. You’re a time-shattered hero.
# ending: e26 ; You lead a resistance in the future and free the ; neutral
-> END

=== s27 ===
# scene: castle_3
You learn the dragons’ secrets. In time, you outwit them and change the course of history.
# ending: e27 ; You learn the dragons’ secrets ; neutral
-> END

=== s28 ===
# scene: castle_4
A portal opens. A fae queen offers to take you to her realm. Do you accept?
+ [Accept] -> s29
+ [Refuse] -> s30

=== s29 ===
# scene: castle_5
You are taken to the Fae Court and given eternal life, but never return to the mortal realm.
# ending: e29 ; You are taken to the Fae Court and given eternal ; neutral
-> END

=== s30 ===
# scene: castle_0
You live a mortal life but retain the memory of fae wonders. You write books that inspire generations.
# ending: e30 ; You live a mortal life but retain the memory of ; neutral
-> END

=== s31 ===
# scene: castle_1
The wizard Maldrin is revealed to be the dragon’s sibling. Do you confront or ally with him?
+ [Confront him] -> s32
+ [Ally with him] -> s33

=== s32 ===
# scene: castle_2
You slay Maldrin and inherit both his power and curse. Darkness follows your legacy.
# ending: e32 ; You slay Maldrin and inherit both his power and ; neutral
-> END

=== s33 ===
# scene: castle_3
You ally with Maldrin and learn to tame dragons. You become the first Dragonlord of Eldoria.
# ending: e33 ; You ally with Maldrin and learn to tame dragons ; neutral
-> END

=== s34 ===
# scene: castle_4
The magical sword speaks. It asks to be returned to the celestial forge. Do you obey?
+ [Return it] -> s35
+ [Keep it] -> s36

=== s35 ===
# scene: castle_5
You return the sword. A phoenix is born from the forge’s flame and grants you fire wings.
# ending: e35 ; You return the sword ; neutral
-> END

=== s36 ===
# scene: castle_0
You keep the sword. It consumes your soul slowly, turning you into a wraith bound to war.
# ending: e36 ; You keep the sword ; neutral
-> END

=== s37 ===
# scene: castle_1
A child approaches you, claiming to be your descendant from a different timeline. Do you trust them?
+ [Trust them] -> s38
+ [Test them] -> s39

=== s38 ===
# scene: castle_2
They guide you to undo a great wrong. Peace is restored across timelines.
# ending: e38 ; They guide you to undo a great wrong ; neutral
-> END

=== s39 ===
# scene: castle_3
They fail the test. You realize they were a trickster spirit in disguise.
# ending: e39 ; They fail the test ; neutral
-> END

