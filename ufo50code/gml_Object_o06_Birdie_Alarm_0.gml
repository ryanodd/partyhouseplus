if (!place_meeting(x, y, o06_Bush) && !place_meeting(x, y, o06_BirdieActivate) && !place_meeting(x, y, o06_Bridge) && !place_meeting(x, y, o06_WallCrack))
{
    visible = true;
    sprite_index = s06_BirdieStand;
}

for (var i = 0; i < 15; i += 1)
{
    if (o06__Game.birdie[i] == (x + (y * 10000000)))
    {
        instance_destroy();
        break;
    }
}
