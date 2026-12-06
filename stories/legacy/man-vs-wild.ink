# title: Man Vs Wild
# genre: Survival
# skin: survival
# blurb: A classic short from the original 2025 collection.

-> s0

=== s0 ===
# scene: forest_0
Your plane crashes in the Arctic. You're alive but freezing. Do you search for shelter or build a fire?
+ [Search for shelter] -> s1
+ [Build a fire] -> s2

=== s1 ===
# scene: forest_1
You find a cave, but it's dark. Do you enter or look elsewhere?
+ [Enter] -> s3
+ [Look elsewhere] -> s4

=== s2 ===
# scene: forest_2
The fire warms you, but wild wolves are drawn to the smoke.
+ [Hide] -> s5
+ [Fight] -> s6

=== s3 ===
# scene: forest_3
Inside the cave, you find old supplies. Do you take them or leave them?
+ [Take] -> s7
+ [Leave] -> s8

=== s4 ===
# scene: forest_4
You get lost in a snowstorm and freeze. Game over.
# ending: e4 ; You get lost in a snowstorm and freeze ; neutral
-> END

=== s5 ===
# scene: forest_5
You hide and the wolves leave. You're safe… for now.
+ [Track wolves] -> s9
+ [Head toward mountains] -> s10

=== s6 ===
# scene: forest_0
You fight but are overwhelmed. Game over.
# ending: e6 ; You fight but are overwhelmed ; neutral
-> END

=== s7 ===
# scene: forest_1
The supplies include a map and flare. Do you use the flare now or save it?
+ [Use flare] -> s11
+ [Save flare] -> s12

=== s8 ===
# scene: forest_2
You leave the supplies and venture out. A blizzard hits.
+ [Find cover] -> s13
+ [Keep walking] -> s14

=== s9 ===
# scene: forest_3
You find a wolf den and hidden carcass stash.
+ [Steal meat] -> s15
+ [Move away quietly] -> s16

=== s10 ===
# scene: forest_4
You climb a mountain and spot smoke in the distance.
+ [Head toward smoke] -> s17
+ [Stay put] -> s18

=== s11 ===
# scene: forest_5
A plane sees the flare and you're rescued. You survive!
# ending: e11 ; A plane sees the flare and you're rescued ; neutral
-> END

=== s12 ===
# scene: forest_0
You save the flare and continue your journey with hope.
+ [Search for food] -> s19
+ [Follow map] -> s20

=== s13 ===
# scene: forest_1
You find a rocky crevice and shelter inside.
+ [Rest] -> s21
+ [Explore nearby] -> s22

=== s14 ===
# scene: forest_2
You keep walking but collapse from exhaustion. Game over.
# ending: e14 ; You keep walking but collapse from exhaustion ; neutral
-> END

=== s15 ===
# scene: forest_3
The wolves find you stealing. You're mauled. Game over.
# ending: e15 ; The wolves find you stealing ; neutral
-> END

=== s16 ===
# scene: forest_4
You move away safely and continue surviving.
+ [Hunt rabbits] -> s23
+ [Build snow shelter] -> s24

=== s17 ===
# scene: forest_5
You approach smoke and find a remote research base.
+ [Knock] -> s25
+ [Wait and watch] -> s26

=== s18 ===
# scene: forest_0
You stay and build a fire. A passing pilot sees it.
+ [Signal with flare] -> s11
+ [Let them pass] -> s27

=== s19 ===
# scene: forest_1
You find berries and a dead fox. Do you eat the meat or cook it first?
+ [Eat raw] -> s28
+ [Cook first] -> s29

=== s20 ===
# scene: forest_2
The map leads to a ranger station.
+ [Enter station] -> s30
+ [Camp outside] -> s31

=== s21 ===
# scene: forest_3
You rest and recover stamina.
+ [Explore next day] -> s32
+ [Stay longer] -> s33

=== s22 ===
# scene: forest_4
You explore and find wolf tracks.
+ [Follow tracks] -> s34
+ [Avoid tracks] -> s35

=== s23 ===
# scene: forest_5
You hunt successfully and eat well.
# ending: e23 ; You hunt successfully and eat well ; neutral
-> END

=== s24 ===
# scene: forest_0
You build a strong igloo. You're protected from storms.
+ [Rest inside] -> s36
+ [Travel after storm] -> s37

=== s25 ===
# scene: forest_1
A researcher opens the door and rescues you.
# ending: e25 ; A researcher opens the door and rescues you ; neutral
-> END

=== s26 ===
# scene: forest_2
You wait, but wolves ambush you. Game over.
# ending: e26 ; You wait, but wolves ambush you ; neutral
-> END

=== s27 ===
# scene: forest_3
The plane misses your fire. You're left stranded.
# ending: e27 ; The plane misses your fire ; neutral
-> END

=== s28 ===
# scene: forest_4
Eating raw meat makes you sick. Game over.
# ending: e28 ; Eating raw meat makes you sick ; neutral
-> END

=== s29 ===
# scene: forest_5
You cook and survive another day.
# ending: e29 ; You cook and survive another day ; neutral
-> END

=== s30 ===
# scene: forest_0
The station has food and radio gear.
+ [Use radio] -> s38
+ [Stock supplies] -> s39

=== s31 ===
# scene: forest_1
You camp and hear strange sounds all night.
+ [Investigate] -> s40
+ [Ignore] -> s18

=== s32 ===
# scene: forest_2
Exploration leads to a crashed snowmobile.
# ending: e32 ; Exploration leads to a crashed snowmobile ; neutral
-> END

=== s33 ===
# scene: forest_3
You stay and get frostbite. Game over.
# ending: e33 ; You stay and get frostbite ; neutral
-> END

=== s34 ===
# scene: forest_4
Wolf tracks lead to a cave with stored supplies.
# ending: e34 ; Wolf tracks lead to a cave with stored supplies ; neutral
-> END

=== s35 ===
# scene: forest_5
Avoiding tracks keeps you safe.
# ending: e35 ; Avoiding tracks keeps you safe ; neutral
-> END

=== s36 ===
# scene: forest_0
You rest safely inside your igloo.
# ending: e36 ; You rest safely inside your igloo ; neutral
-> END

=== s37 ===
# scene: forest_1
You travel after the storm and find help nearby.
# ending: e37 ; You travel after the storm and find help nearby ; neutral
-> END

=== s38 ===
# scene: forest_2
The radio contacts a rescue team. You're saved!
# ending: e38 ; The radio contacts a rescue team ; neutral
-> END

=== s39 ===
# scene: forest_3
You gather food and gain energy for the next journey.
# ending: e39 ; You gather food and gain energy for the next jou ; neutral
-> END

=== s40 ===
# scene: forest_4
You discover an ice cave echoing with whispers…
# ending: e40 ; You discover an ice cave echoing with whispers… ; neutral
-> END

