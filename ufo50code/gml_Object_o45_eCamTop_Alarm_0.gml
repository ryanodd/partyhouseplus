if (!o45__Game.spotlightsOn)
{
    img = 1;
}
else
{
    var _camfollow = instance_nearest(x, y + 32, o45_eCamSpotTop);
    
    if (_camfollow != -4)
        img = 1 + sign((_camfollow.x + 16) - x);
}

alarm[0] = moveTime;
