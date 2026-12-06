ox = 0;
oy = 0;

if (o35_Game.currentEnviron == 1)
    si = 58;
else if (o35_Game.currentEnviron == 2)
    si = 64;
else
    si = 24;

sirange = 3;
visRangeMax = 2;
visRangeMin = 0;
isWall = false;
canMove = false;
used = false;
interactName[0] = scrString("env_switch_prompt");
interactRange = 0;
switchID = "Z";
flipped = false;
