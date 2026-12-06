lifeMax = 30;
life = lifeMax;
alarm[0] = 1;
playX = 0;

if (x >= 1152)
    playX = 1152;
else if (x >= 768)
    playX = 768;
else if (x >= 384)
    playX = 384;

playWidth = 384;
leftWall = x < (playX + (playWidth / 2));
