depth = -10000;
state = 0;
substate = 0;
miscCount = 0;
miscCount2 = 0;
scrInputClear();
obj = instance_create(128, 480, o35b__Player);
screenWidth = 384;
screenHeight = 216;
areaX = 0;
areaY = screenHeight;
areaWidth = screenWidth * 4;
areaHeight = screenHeight * 4;
sel = 0;
currChar = -1;
findNextEnemy = false;

for (i = 0; i < 8; i++)
    enemies[i] = -1;

soundDamage = sfx_punch00;
soundDie = sfx_die00;
soundCheck = sfx_special00;
