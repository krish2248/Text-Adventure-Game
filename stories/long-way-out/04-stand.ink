=== hunting_stand ===
# scene: yukon_creek_forest
# mood: cold
# music: wind
~ heading = 20
~ chill(1)
"There's a hunting stand up the creek," Ray told you in the night, between jokes. "Outfitter used to bring Germans up here for moose. Eighties. Might be a cache."
You follow the creek up through the spruce for an hour, Ines beside you, the snow squeaking. The creek talks to itself under a skin of ice. A raven follows you from tree to tree, commenting.
The stand is a platform of grey poles lashed between three spruce, a ladder with half its rungs gone. Beneath it, a meat cache on stilts, its door wired shut. Ines climbs the stilts like a squirrel and twists the wire loose.
Inside: a mouse-chewed sleeping bag, a tin of lamp oil, a box of .30-06 shells, and wrapped in an oily canvas sheet, a bolt-action rifle that someone left here thirty years ago and never came back for.
~ rifle = true
~ lift(1)
"My grandpa had one like that," Ines says. "He said a rifle in the bush is a tool. Like an axe. You don't love it. You don't hate it. You just keep it clean."
On the way back down, at the edge of a willow flat, you see the moose.
-> stand_moose

= stand_moose
A bull, enormous, black against the snow, its breath smoking. Its antlers are wider than you are tall. It hasn't seen you. It's stripping willow bark with a sound like someone tearing cloth.
That much meat would feed the three of you for a month. It would also take a whole day to butcher, and the smell of it would carry for miles, to everything in this valley that eats meat.
* [Shoot it] -> stand_shoot
* [Let it go] -> stand_let_go
* [Let Ines decide] -> stand_ines

= stand_shoot
~ moose = true
~ eat(10)
~ chill(2)
~ hurt(1)
# sfx: gunshot
The shot cracks off the hills. The bull takes three steps and goes down on its knees, almost gently, like it's lying down to sleep.
It takes you and Ines the rest of the day to do what has to be done, your arms red to the elbow, your breath steaming, and you carry back as much as you can carry and cache the rest high in a tree. You've never been so tired or so filthy. That night you eat until you can't move, and Ray says it's the best steak he's ever had, and nobody is hungry anymore.
But all night, out in the dark, you can hear things finding what's left of the moose.
~ bear_seen = true
-> vitals -> morning.day_plan

= stand_let_go
~ lift(1)
You lower the rifle. The bull lifts its head, as if it heard you decide, and looks straight at you with an eye like a wet black stone. Then it turns and walks, unhurried, into the willows, and is gone.
"Good," Ines says quietly. "It's not hungry enough yet. We're not hungry enough yet."
-> morning.day_plan

= stand_ines
~ ines_trust += 2
You hold the rifle out to her. She looks at it, and at you, surprised.
"Your land," you say. "Your call."
She thinks about it for a long time. Then she shakes her head. "Not yet," she says. "If we're still here in three days, then yes. My grandpa said you only take what you need on the day you need it." She hands the rifle back. "Thank you for asking."
-> morning.day_plan

=== ending_alone ===
# scene: yukon_logging_road
# mood: snow
# music: wind
The truck that picks you up is a pipeline crew pickup, and the men in it don't say much, just turn the heat up and hand you a thermos and drive you to the clinic in Mayo, where you tell the RCMP everything: the lake, the ridge, the fire, the girl and the pilot.
The helicopter goes out at first light.
They find the camp. They find the fire, long cold. They find Ray in the shelter, wrapped in both sleeping bags, the flare gun in his lap with no flares in it. He'd fired them both, the second night, at a plane that wasn't there.
Ines isn't with him. Her tracks go down to the lake, and out onto the ice, toward a cabin on the far shore that you never told anyone about. The tracks stop in the middle.
You go back every October. You stand on the shore and you don't go out onto the ice. You promised her you'd send someone. You did. Just not fast enough.
# ending: alone ; Alone ; bad
-> END
