ox = 0;
oy = 0;
si = 83;
sirange = 3;
visRangeMax = 3;
visRangeMin = 0;
isWall = false;
canMove = false;
used = false;
interactRange = 0;
talkMode = 0;
give = "nothing";
dialogOption = o35_Game.redKnightEncounters;
wasEncountered = false;

if (o35_Game.redKnightEncounters > o35_Game.currentEnviron && o35_Game.currentFloor != 6)
    instance_destroy();
else
    event_user(1);
