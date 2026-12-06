hspeed = cos(degtorad(moveCount)) * 0.1;
moveCount += 6;

if (life > 0)
    life -= 1;
else
    instance_destroy();
