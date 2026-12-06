if ((ox == o35_Game.pX || oy == o35_Game.pY) && abs(ox - o35_Game.pX) <= visRangeMax && abs(oy - o35_Game.pY) <= visRangeMax)
{
    if (max(abs(ox - o35_Game.pX), abs(oy - o35_Game.pY)) >= 4)
        exit;
    
    if (max(abs(ox - o35_Game.pX), abs(oy - o35_Game.pY)) >= 3)
    {
        scrFX(sFX_ExplosionSmall, 0.5, room_width / 2, room_height / 2);
    }
    else
    {
        var _xplode = scrFX(sFX_ExplosionBig, 0.5, room_width / 2, room_height / 2);
        
        if (max(abs(ox - o35_Game.pX), abs(oy - o35_Game.pY)) < 2)
        {
            _xplode.image_xscale = 2;
            _xplode.image_yscale = 2;
        }
    }
}
