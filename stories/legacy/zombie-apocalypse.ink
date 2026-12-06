# title: Zombie Apocalypse
# genre: Horror
# skin: footage
# blurb: A classic short from the original 2025 collection.

-> s0

=== s0 ===
# scene: ruins_0
The zombie outbreak has begun. You're in a city under lockdown. Do you search for supplies or try to escape immediately?
+ [Search for supplies] -> s1
+ [Escape immediately] -> s2

=== s1 ===
# scene: ruins_1
You find a backpack with food and a bat. Zombies are nearby. Do you fight or hide?
+ [Fight] -> s3
+ [Hide] -> s4

=== s2 ===
# scene: ruins_2
You sneak out of the city but run into a horde. Do you run through them or hide in a car?
+ [Run through] -> s5
+ [Hide in car] -> s6

=== s3 ===
# scene: ruins_3
You bash your way through a few zombies but get bitten. You turn. Game over.
# ending: e3 ; You bash your way through a few zombies but get ; neutral
-> END

=== s4 ===
# scene: ruins_4
You hide and the zombies pass. You move on.
+ [Search nearby buildings] -> s7
+ [Climb to a rooftop] -> s8

=== s5 ===
# scene: ruins_5
You are overwhelmed by the horde. Game over.
# ending: e5 ; You are overwhelmed by the horde ; neutral
-> END

=== s6 ===
# scene: ruins_0
You hide in the car and find keys inside. Drive away?
+ [Drive away] -> s9
+ [Abandon car] -> s10

=== s7 ===
# scene: ruins_1
You find medicine and a map in a pharmacy.
+ [Use map to plan] -> s11
+ [Rest in pharmacy] -> s12

=== s8 ===
# scene: ruins_2
You reach the rooftop and signal a chopper. No one sees you.
+ [Try again tomorrow] -> s13
+ [Leave rooftop] -> s14

=== s9 ===
# scene: ruins_3
You drive to the outskirts and see a military blockade.
+ [Approach blockade] -> s15
+ [Avoid it] -> s16

=== s10 ===
# scene: ruins_4
You abandon the car and head into the woods.
+ [Camp] -> s17
+ [Keep walking] -> s18

=== s11 ===
# scene: ruins_5
The map shows a safe zone to the north.
+ [Head north] -> s19
+ [Look for survivors] -> s20

=== s12 ===
# scene: ruins_0
You sleep too long and are found. Game over.
# ending: e12 ; You sleep too long and are found ; neutral
-> END

=== s13 ===
# scene: ruins_1
You try again tomorrow and see a drone. Do you light a flare?
+ [Yes] -> s21
+ [No] -> s22

=== s14 ===
# scene: ruins_2
You leave the rooftop and fall into an alley ambush. Game over.
# ending: e14 ; You leave the rooftop and fall into an alley amb ; neutral
-> END

=== s15 ===
# scene: ruins_3
The soldiers check you for bites. You're clean. You're let in!
# ending: e15 ; The soldiers check you for bites ; neutral
-> END

=== s16 ===
# scene: ruins_4
You avoid the blockade and find a quiet highway.
+ [Follow highway] -> s23
+ [Head into woods] -> s24

=== s17 ===
# scene: ruins_5
You camp and are awoken by howls. Wolves?
+ [Climb tree] -> s25
+ [Stay quiet] -> s26

=== s18 ===
# scene: ruins_0
You collapse from exhaustion. Game over.
# ending: e18 ; You collapse from exhaustion ; neutral
-> END

=== s19 ===
# scene: ruins_1
You meet a family. Do you join them or stay solo?
+ [Join them] -> s27
+ [Stay solo] -> s28

=== s20 ===
# scene: ruins_2
You head north but lose the map in a storm.
+ [Follow stars] -> s29
+ [Wait for clear skies] -> s30

=== s21 ===
# scene: ruins_3
The drone alerts a rescue team. You're picked up!
# ending: e21 ; The drone alerts a rescue team ; neutral
-> END

=== s22 ===
# scene: ruins_4
The drone ignores you. You're left behind.
# ending: e22 ; The drone ignores you ; neutral
-> END

=== s23 ===
# scene: ruins_5
The highway leads to a broken-down bus.
+ [Search bus] -> s31
+ [Move on] -> s32

=== s24 ===
# scene: ruins_0
The woods hide a supply cache.
+ [Take supplies] -> s33
+ [Set up camp] -> s34

=== s25 ===
# scene: ruins_1
You climb a tree and stay safe.
# ending: e25 ; You climb a tree and stay safe ; neutral
-> END

=== s26 ===
# scene: ruins_2
You stay quiet and the wolves leave.
# ending: e26 ; You stay quiet and the wolves leave ; neutral
-> END

=== s27 ===
# scene: ruins_3
The family protects you. You find hope again.
# ending: e27 ; The family protects you ; neutral
-> END

=== s28 ===
# scene: ruins_4
You go solo and are overwhelmed. Game over.
# ending: e28 ; You go solo and are overwhelmed ; neutral
-> END

=== s29 ===
# scene: ruins_5
You follow the stars and find a glowing city ahead.
# ending: e29 ; You follow the stars and find a glowing city ahe ; neutral
-> END

=== s30 ===
# scene: ruins_0
You wait and freeze overnight. Game over.
# ending: e30 ; You wait and freeze overnight ; neutral
-> END

=== s31 ===
# scene: ruins_1
You find meds and a radio in the bus.
+ [Use radio] -> s35
+ [Save it] -> s36

=== s32 ===
# scene: ruins_2
You move on and spot a military convoy.
+ [Flag them down] -> s37
+ [Hide] -> s38

=== s33 ===
# scene: ruins_3
The supplies keep you strong through the storm.
# ending: e33 ; The supplies keep you strong through the storm ; neutral
-> END

=== s34 ===
# scene: ruins_4
You camp but zombies find your fire. Game over.
# ending: e34 ; You camp but zombies find your fire ; neutral
-> END

=== s35 ===
# scene: ruins_5
You call for help. A voice responds: help is coming.
# ending: e35 ; You call for help ; neutral
-> END

=== s36 ===
# scene: ruins_0
You save the radio and listen for updates.
# ending: e36 ; You save the radio and listen for updates ; neutral
-> END

=== s37 ===
# scene: ruins_1
The convoy stops and takes you in.
# ending: e37 ; The convoy stops and takes you in ; neutral
-> END

=== s38 ===
# scene: ruins_2
You hide, but they drive off without seeing you.
# ending: e38 ; You hide, but they drive off without seeing you ; neutral
-> END

