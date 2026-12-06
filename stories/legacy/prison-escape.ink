# title: Prison Escape
# genre: Thriller
# skin: noir
# blurb: A classic short from the original 2025 collection.

-> s0

=== s0 ===
# scene: prison_0
You're locked in Ironclad Prison for a crime you didn’t commit. Do you bribe a guard or dig a tunnel?
+ [Bribe guard] -> s1
+ [Dig tunnel] -> s2

=== s1 ===
# scene: prison_1
The guard takes your money and reports you. You're sent to solitary confinement.
# ending: e1 ; The guard takes your money and reports you ; neutral
-> END

=== s2 ===
# scene: prison_2
You dig a tunnel using a spoon. After days of effort, you hit a hollow wall. Do you break through or hide the tunnel for now?
+ [Break through] -> s3
+ [Hide it for now] -> s4

=== s3 ===
# scene: prison_3
You break through and find an old sewer line. It smells foul but might lead to freedom.
+ [Enter sewer] -> s5
+ [Go back to cell] -> s6

=== s4 ===
# scene: prison_4
You hide the tunnel. That night, guards inspect your cell. Do you stay calm or distract them?
+ [Stay calm] -> s7
+ [Distract them] -> s8

=== s5 ===
# scene: prison_5
You crawl through the sewer, avoiding rats and debris. You reach a rusty ladder going up.
+ [Climb ladder] -> s9
+ [Keep moving in sewer] -> s10

=== s6 ===
# scene: prison_0
You return to your cell, but someone saw the tunnel. The warden has you watched.
# ending: e6 ; You return to your cell, but someone saw the tun ; neutral
-> END

=== s7 ===
# scene: prison_1
You stay calm and the guards leave. Your tunnel is safe… for now.
+ [Continue digging later] -> s11

=== s8 ===
# scene: prison_2
You cause a distraction and the guards leave early. It worked, but now you're on their radar.
+ [Speed up your escape] -> s11

=== s9 ===
# scene: prison_3
The ladder leads to a locked hatch. Do you force it or listen for guards?
+ [Force it open] -> s12
+ [Listen first] -> s13

=== s10 ===
# scene: prison_4
You continue through the sewer and find a prison transport dock. A boat is tied up nearby.
+ [Steal the boat] -> s14
+ [Wait and observe] -> s15

=== s11 ===
# scene: prison_5
You dig deeper and find an old storage tunnel with uniforms and tools.
+ [Take guard uniform] -> s16
+ [Take tools] -> s17

=== s12 ===
# scene: prison_0
You force the hatch open — but trip an alarm. Guards catch you mid-escape.
# ending: e12 ; You force the hatch open — but trip an alarm ; neutral
-> END

=== s13 ===
# scene: prison_1
You hear guards above. You wait until they leave, then escape silently into the night.
+ [Run into woods] -> s18
+ [Hide near the fence] -> s19

=== s14 ===
# scene: prison_2
You quietly steal the boat and row through the mist. But a spotlight appears.
+ [Duck low] -> s20
+ [Abandon boat] -> s21

=== s15 ===
# scene: prison_3
You see a schedule for prisoner transport and note a shift change at midnight.
+ [Plan escape during shift change] -> s22

=== s16 ===
# scene: prison_4
You take a crowbar and rope. They may help you later.
+ [Continue into storage tunnel] -> s23

=== s17 ===
# scene: prison_5
You run into the woods, branches scratching your skin. You find a road.
+ [Flag down a car] -> s24
+ [Hide until morning] -> s25

=== s18 ===
# scene: prison_0
You hide near the fence and overhear guards talking. One mentions a weak spot in the west wall.
+ [Investigate weak wall] -> s26

=== s19 ===
# scene: prison_1
You duck just in time. The spotlight passes over. You drift away safely.
+ [Head toward open sea] -> s27
+ [Follow riverbank] -> s28

=== s20 ===
# scene: prison_2
You abandon the boat and swim to shore. You're soaked but alive.
+ [Find shelter] -> s29
+ [Head for nearest road] -> s30

=== s21 ===
# scene: prison_3
During shift change, you blend in with the guards and walk out the front gate.
+ [Disappear into the city] -> s31
+ [Seek out the real criminal] -> s32

=== s22 ===
# scene: prison_4
You find a hole leading to an old prison laundry system. It might lead outside.
+ [Climb in] -> s33
+ [Set it as backup plan] -> s34

=== s23 ===
# scene: prison_5
A kind driver gives you a ride. You fake a story. He drops you near a bus terminal.
+ [Take the bus far away] -> s35
+ [Buy disguise items] -> s36

=== s24 ===
# scene: prison_0
You hide until dawn. It’s safer now to move — but you’re cold and hungry.
+ [Search for food] -> s37
+ [Break into nearby cabin] -> s38

=== s25 ===
# scene: prison_1
The weak wall leads to a cliffside path. Dangerous but possible.
+ [Climb the path] -> s39
+ [Look for safer route] -> s40

=== s26 ===
# scene: prison_2
You row toward the open sea and eventually find a fishing boat. They take you in.
# ending: e26 ; You row toward the open sea and eventually find ; neutral
-> END

=== s27 ===
# scene: prison_3
You follow the riverbank and find a ranger station. Do you risk asking for help?
+ [Ask for help] -> s41
+ [Keep moving] -> s42

=== s28 ===
# scene: prison_4
You find shelter in a barn. You sleep, finally free. But your future remains uncertain.
# ending: e28 ; You find shelter in a barn ; neutral
-> END

=== s29 ===
# scene: prison_5
You find a small town. You're free, but posters of your face are everywhere.
# ending: e29 ; You find a small town ; neutral
-> END

=== s30 ===
# scene: prison_0
You enter the city underground and begin your hunt to clear your name.
# ending: e30 ; You enter the city underground and begin your hu ; neutral
-> END

=== s31 ===
# scene: prison_1
You climb into the laundry tunnel and escape through a delivery chute.
# ending: e31 ; You climb into the laundry tunnel and escape thr ; neutral
-> END

=== s32 ===
# scene: prison_2
You save the tunnel as a backup. Smart move. It’ll be useful later.
+ [Focus on guard routines now] -> s22

=== s33 ===
# scene: prison_3
You board a bus to a distant state. A new life awaits.
# ending: e33 ; You board a bus to a distant state ; neutral
-> END

=== s34 ===
# scene: prison_4
You buy clothes, hat, and sunglasses. A near-perfect disguise.
+ [Mingle in the crowd] -> s43

=== s35 ===
# scene: prison_5
You search for berries and find an abandoned lunch box. Lucky!
+ [Eat and move on] -> s30

=== s36 ===
# scene: prison_0
The cabin has food and clothes. But a radio plays news of your escape.
+ [Turn it off and rest] -> s44
+ [Leave immediately] -> s45

=== s37 ===
# scene: prison_1
You climb the path, narrowly avoiding a fall. You emerge into the wild — free.
# ending: e37 ; You climb the path, narrowly avoiding a fall ; neutral
-> END

=== s38 ===
# scene: prison_2
You search and find a drainage tunnel — longer but safer.
+ [Take it] -> s33

=== s39 ===
# scene: prison_3
The ranger recognizes you but pretends not to. He points you toward a safe house.
+ [Trust him and go] -> s46

=== s40 ===
# scene: prison_4
You avoid the ranger station. You're tired, but determined.
# ending: e40 ; You avoid the ranger station ; neutral
-> END

=== s41 ===
# scene: prison_5
Your disguise works. You vanish into the crowd — just another face in the city.
# ending: e41 ; Your disguise works ; neutral
-> END

=== s42 ===
# scene: prison_0
You rest in the cabin. At dawn, you leave and begin your new life.
# ending: e42 ; You rest in the cabin ; neutral
-> END

=== s43 ===
# scene: prison_1
You vanish into the forest — hunted, haunted, but free. For now.
# ending: e43 ; You vanish into the forest — hunted, haunted, bu ; neutral
-> END

=== s44 ===
# scene: prison_2
The safe house gives you shelter, a passport, and a second chance.
# ending: e44 ; The safe house gives you shelter, a passport, an ; neutral
-> END

=== s45 ===
# scene: prison_3
You leave at once, cutting through the pines in the dark. By sunrise you reach the highway, and a trucker who asks no questions. Freedom — for now.
# ending: e45 ; You leave at once, cutting through the pines in ; neutral
-> END

=== s46 ===
# scene: prison_4
The ranger's safe house is real: a cellar, a bunk, a new name in an envelope. For the first time in years you sleep without listening for footsteps.
# ending: e46 ; The ranger's safe house is real: a cellar, a bun ; neutral
-> END

