function scr03_Score(arg0)
{
    if (!instance_exists(o03_Mas))
        exit;
    
    if (!instance_exists(oPlayer))
        exit;
    
    var _scoreImg;
    
    if (arg0 == 50)
        _scoreImg = 0;
    else if (arg0 == 100)
        _scoreImg = 1;
    else if (arg0 == 200)
        _scoreImg = 2;
    else
        _scoreImg = 3;
    
    var pfx = instance_create(oPlayer.x - 8, oPlayer.y - 12, o03_Score);
    pfx.image_index = _scoreImg;
    
    with (o03_Mas)
    {
        points += arg0;
        pointsPart += arg0;
        
        if (pointsPart < 1000)
        {
            scrSfx(soundGetScore, 50);
        }
        else
        {
            scrSfx(soundGetExtend, 70);
            pointsPart -= 1000;
            lifeIndicator = 0;
            
            if (global.g03_lives < 99)
                global.g03_lives++;
            
            if (global.g03_lives > global.g03_highestShipCount)
                global.g03_highestShipCount = global.g03_lives;
            
            if (global.g03_lives >= global.g03_gardenThresh)
                scrWin(global.GARDEN_WIN);
            
            var pfxx = instance_create(pfx.x, pfx.y - 8, o03_Score);
            pfxx.sprite_index = s03_ExLife;
        }
    }
}
