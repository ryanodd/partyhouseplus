if (currArea == 6)
    exit;

if (room != rm37_Incremental2)
    exit;

if (instance_exists(oPlayer))
{
    if (oPlayer.x < (areaX + (areaWidth / 2)))
    {
        var twister = instance_create(areaX + areaWidth + 16, areaY + (rand(1, areaHeight / 16) * 16), o37_eTwister);
        twister.direction = 180;
        twister.speed = rand(1, 2);
    }
    else
    {
        var twister = instance_create(areaX - 16, areaY + (rand(1, areaHeight / 16) * 16), o37_eTwister);
        twister.direction = 0;
        twister.speed = rand(1, 2);
        twister.image_xscale = -1;
    }
}

alarm[0] = 60;
