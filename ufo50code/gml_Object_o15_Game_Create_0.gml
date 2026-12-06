scrInputClear();
state = -2;
substate = 0;
miscCount = 0;
level = 1;
signLevel = 1;
borderY = 0;
coins = 0;
key1 = false;
key2 = false;
key3 = false;
textTimer = 0;
activeInput = false;
yview_previous = -1;
platform_count_previous = -1;
jumpthru_count_previous = -1;
depth = 3;
metaTrigger = 0;
scrRandomize(3939);
scr15_AttractMode();
NUM_UNIQUE_ITEMS = 6;
shopItems[0] = 0;
shopItems[1] = 1;
shopItems[2] = 2;
shopItems[3] = 3;
shopItems[4] = 4;
shopItems[5] = 5;
shopItems[6] = 6;
shopItems[7] = 7;
shopItems[8] = 8;
shopPrices[0] = 20;
shopPrices[1] = 20;
shopPrices[2] = 15;
shopPrices[3] = 15;
shopPrices[4] = 10;
shopPrices[5] = 10;
shopPrices[6] = 5;
shopPrices[7] = 20;
shopPrices[8] = 30;

for (var i = 0; i < 50; i++)
{
    n = rand(0, 8);
    m = rand(0, 8);
    k = shopItems[n];
    shopItems[n] = shopItems[m];
    shopItems[m] = k;
    k = shopPrices[n];
    shopPrices[n] = shopPrices[m];
    shopPrices[m] = k;
}

shopMagnet = 0;
shopJump = 0;

for (var i = 0; i < 9; i++)
{
    if (shopItems[i] == 6)
        shopMagnet = i;
}

if (shopMagnet > 2)
{
    shopItems[shopMagnet] = shopItems[2];
    shopItems[2] = 6;
    shopPrices[shopMagnet] = shopPrices[2];
    shopPrices[2] = 5;
}

for (var i = 0; i < 9; i++)
{
    if (shopItems[i] == 8)
        shopJump = i;
}

if (shopJump < 3)
{
    n = rand(3, 8);
    shopItems[shopJump] = shopItems[n];
    shopItems[n] = 8;
    shopPrices[shopJump] = shopPrices[n];
    shopPrices[n] = 30;
}

for (var i = 0; i < 9; i++)
    shopBought[i] = 0;

iRecov = 0;
iGun = 0;
iFoot = 0;
iMagnet = 0;
iLightning = 0;
iJump = 0;
GARDEN_GOAL = 2;

if (global.cheatID == 1)
{
    iRecov = 2;
    iGun = 2;
    iFoot = 2;
    iMagnet = 1;
    iLightning = 1;
    iJump = 1;
    global.g15_QuickRestart = true;
}

soldOutCount = 0;
notEnoughCount = 0;
LEVEL_HEIGHT = 5328;
scrLoadGame();
scrResetSpeedRun();
var n = 0;

if (highPoint >= 30000)
    n = 3;
else if (highPoint >= 20000)
    n = 2;
else if (highPoint >= 10000)
    n = 1;

var m = highPoint - (n * 10000);

if (m != 0)
    instance_create(384 * n, LEVEL_HEIGHT - m, o15_HighPointLine);

if (!inRecordOrPlayback())
    instance_create(192, -32, o15_IntroFall);

introSoundTrig = false;
