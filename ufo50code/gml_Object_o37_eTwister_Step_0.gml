if (room == rm37_Incremental)
{
    instance_destroy();
    exit;
}

vspeed = cos(moveCount);
moveCount += 0.02;

if (direction == 180 && x < (o37_Game.areaX - 16))
    instance_destroy();
else if (direction == 0 && x > (o37_Game.areaX + o37_Game.areaWidth + 16))
    instance_destroy();
