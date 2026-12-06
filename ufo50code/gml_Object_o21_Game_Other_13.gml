if (numPlayers == 1)
{
    journeyTimer++;
    var _perPrev = percent;
    
    if (percent != targetPercent && (timer % 4) == 0)
        percent = approach(percent, targetPercent, 1);
    
    if (_perPrev < GARDEN_GOAL && percent >= GARDEN_GOAL)
        scrWin(global.GARDEN_WIN);
    
    if (shells != targetShells && (timer % 16) == 0)
    {
        if (shells < targetShells)
        {
            scrSfx(soundCollectShell, 60);
            
            with (waldorf)
            {
                var star = scrFX(s21_Star, 0.2, x, y);
                
                if (verify(star))
                {
                    star.direction = (other.shells % 6) * 60;
                    star.speed = 0.5;
                }
                
                star = scrFX(s21_Star, 0.2, x, y);
                
                if (verify(star))
                {
                    star.direction = ((other.shells % 6) * 60) + 120;
                    star.speed = 0.5;
                }
                
                star = scrFX(s21_Star, 0.2, x, y);
                
                if (verify(star))
                {
                    star.direction = ((other.shells % 6) * 60) + 240;
                    star.speed = 0.5;
                }
            }
        }
        
        shells = approach(shells, targetShells, 1);
    }
    
    windTheme = floor(percent / 20);
}

if (numPlayers == 2)
{
    journeyTimer++;
    
    if (journeyTimer >= 24)
    {
        with (o21_PenguinSpeech)
            instance_destroy();
    }
    
    if (verify(waldorf) && verify(waldorf2))
    {
        if (((journeyTimer - 32) % 330) == 0)
        {
            var lps = 0;
            var xx, yy;
            
            do
            {
                do
                {
                    xx = scrIRandomRange(0, 11);
                    yy = scrIRandomRange(0, 10);
                }
                until ((xx >= 3 && xx <= 7) || yy >= 1);
                
                xx = camera_get_view_x(view_get_camera(0)) + (xx * 32);
                yy = camera_get_view_y(view_get_camera(0)) + (yy * 16);
                lps++;
                
                if (lps > 100)
                    break;
            }
            until (point_distance(waldorf.x, waldorf.y, xx, yy) >= 128 && point_distance(waldorf2.x, waldorf2.y, xx, yy) >= 128 && !collision_rectangle(xx, yy, xx + 31, yy + 15, o21_Platform, 0, 1));
            
            instance_create(xx, yy, o21_FishAppear);
        }
    }
    
    platDestroyTimer++;
    
    if (platDestroyTimer >= 200 && instance_number(o21_Platform) > 0)
    {
        platDestroyTimer = 0;
        var highestPlatforms = false;
        var highestHeight = 2000;
        var h = 0;
        
        with (o21_Platform)
        {
            if (y <= highestHeight)
                highestHeight = y;
        }
        
        with (o21_Platform)
        {
            if (y == highestHeight)
            {
                highestPlatforms[h] = id;
                h++;
            }
        }
        
        var chosenPlat = highestPlatforms[scrIRandomRange(0, h - 1)];
        
        with (chosenPlat)
            destroy = true;
    }
}

if (windDirection != 0)
{
    var wGap, wShift;
    
    if (windDirection == WIND_RIGHT)
    {
        wShift = -80;
        wGap = 64;
    }
    else if (windDirection == WIND_DOWN)
    {
        wShift = -10;
        wGap = 55;
    }
    else if (windDirection == WIND_LEFT)
    {
        wShift = -80;
        wGap = 64;
    }
    
    windTimer++;
    
    if (windTimer == 10)
    {
        for (var i = 0; i < (round(384 / wGap) + 1); i++)
        {
            for (var j = 0; j < (round(216 / wGap) + 1); j++)
                instance_create(camera_get_view_x(view_get_camera(0)) + (wGap * (i * 2)), camera_get_view_y(view_get_camera(0)) + (wGap * (j * 2)), o21_WindParticle);
        }
    }
    
    if (windTimer > 20)
    {
        windTimer = 0;
        
        for (var i = 0; i < (round(384 / wGap) + 1); i++)
        {
            for (var j = 0; j < (round(216 / wGap) + 1); j++)
                instance_create(camera_get_view_x(view_get_camera(0)) + (wGap * ((i * 2) + 1)) + wShift, camera_get_view_y(view_get_camera(0)) + (wGap * ((j * 2) + 1)), o21_WindParticle);
        }
    }
}
