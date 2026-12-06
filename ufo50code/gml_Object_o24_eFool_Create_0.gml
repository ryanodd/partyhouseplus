event_inherited();
activeState = STATE_ACTIVE;
deathType = 1;
type = scrChoose(0, 0, 0, 0, 0, 0, 0, 1);

if (global.g24_deaths >= 4)
    type = scrChoose(0, 0, 1);

slash = -4;
spd = 1.3;
tAir = 0;
tAtt = 0;
aMode = 0;
jumpSpawn = false;
sRun[0] = s24_eFool;
sAtt[0] = s24_eFoolSlash;
sDead[0] = s24_eFoolDead;
sPeek[0] = s24_eFoolPeek;
sRun[1] = s24_eFoolB;
sAtt[1] = s24_eFoolBThrow;
sDead[1] = s24_eFoolBDead;
sPeek[1] = s24_eFoolBPeek;
init = false;
image_speed = 0.16666666666666666;
visible = false;
