p1 = instance_create(96, 64, o08_Ufo);

if (global.gv08_stage != 4)
    debrisOn = true;
else
    debrisOn = false;

stepWave = 0;
tWave = 0;

with (o08_BG_A)
    event_user(EVENT_RESET);

with (o08_Wall)
    image_index = 0;

spawnCount = 0;
hitCount = 0;
perScore[0] = 0;
perScore[1] = 0;
perScore[2] = 0;
perScore[3] = 0;
strExtraLives = string_format(global.gv08_lives, 2, 0);
strExtraLives = string_replace_all(strExtraLives, " ", "0");
strDialogue[0] = "";
strDialogue[1] = "";
strDialogue[2] = "";
strDialogue[3] = "";
lineDialogue = 0;
stepDialogue = 0;
tranState = 0;
tTran = 0;
sizTran = 192;
bPoints = 0;
bonusLevel = 1;
bonusAnim = 0;
stagePre = 0;
balloonWave = 0;
balloonCount = 0;
