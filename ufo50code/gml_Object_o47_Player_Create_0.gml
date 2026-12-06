depth = -100;
noControl = false;
levelscore = 0;
levelmiss = 0;
totalmiss = 0;
coopEnabled = 0;
coopEnabledTime = 0;
player2flash = 0;
nodrifttimer = 0;
drifttextflash = 0;
aimspritetimer = 0;
event_user(1);
credit = 3;
pscoredrawn = 0;
pscore = 0;
ugrav = 0.1;
driftDecrementRate = 0.5;
driftgrade = 1;
driftdecrementstart = 0;
gauge1 = 108;
gauge2 = 216;
gauge3 = 324;
groundlevel = 168;
accelRate = 0.3;
accelMax = 3;
deccelRate = 0.1;
deccelMax = -5;
staticFric = 0.1;
latestFire = 1;

if (inRecordOrPlayback())
{
    opening = false;
    openingtimer = 84;
    openingtime = 84;
    driftgrade = 2;
    driftgauge = gauge1 + 50;
    pdriftgauge = driftgauge;
    pscore = 5200;
    pscoredrawn = pscore;
    xx = x;
    yy = y;
    xsp = 0;
}
else
{
    opening = true;
    openingtimer = 0;
    openingtime = 84;
    xx = 0;
    yy = y;
    xsp = 10;
}

scrInputClear();
scrInputClearBoth();
