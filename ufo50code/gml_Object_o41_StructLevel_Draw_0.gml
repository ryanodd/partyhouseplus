if (!verify(o41_Game))
    exit;

if (scr41_GetLevel() == LEVEL_MICRO && o41_Game.shrinkZone != SHRINK_ROOM && !o41_Game.blackScreen && is_array(smoothPalette))
{
    for (var h = 0; h < 3; h++)
    {
        for (var i = 0; i < 8; i++)
        {
            for (var j = 0; j < 3; j++)
            {
                var placeX = (h * 512) + (i * 64);
                
                if (placeX == 0 && microMapLeft == MICROMAP_PIT && !o41_Game.microInterior)
                    continue;
                
                if (placeX >= (room_width - 64) && microMapRight == MICROMAP_PIT && !o41_Game.microInterior)
                    continue;
                
                if (j == 0 && microPattern[i][j] != microPattern[i][j + 1])
                    scrSpriteColored(s41_MicroPatterns, 1, placeX, 496, 1, 1, smoothPalette[microPattern[i][j]]);
                
                if (j == 1 && microPattern[i][j] != microPattern[i][j + 1])
                    scrSpriteColored(s41_MicroPatterns, 1, placeX, 544, 1, 1, smoothPalette[microPattern[i][j]]);
            }
        }
    }
    
    for (var h = 0; h < 3; h++)
    {
        for (var i = 0; i < 8; i++)
        {
            for (var j = 0; j < 3; j++)
            {
                var placeX = (h * 512) + (i * 64) + 64;
                
                if (placeX <= 64 && microMapLeft == MICROMAP_PIT && !o41_Game.microInterior)
                    continue;
                
                if (placeX >= (room_width - 128) && microMapRight == MICROMAP_PIT && !o41_Game.microInterior)
                    continue;
                
                var next_i = i + 1;
                
                if (next_i > 7)
                    next_i = 0;
                
                if (j == 0 && microPattern[i][j] != microPattern[next_i][j])
                    scrSpriteColored(s41_MicroPatterns, 2, placeX, 480, 1, 1, smoothPalette[microPattern[i][j]]);
                
                if (j == 1 && microPattern[i][j] != microPattern[next_i][j])
                {
                    scrSpriteColored(s41_MicroPatterns, 2, placeX, 496, 1, 1, smoothPalette[microPattern[i][j]]);
                    scrSpriteColored(s41_MicroPatterns, 2, placeX, 512, 1, 1, smoothPalette[microPattern[i][j]]);
                    scrSpriteColored(s41_MicroPatterns, 2, placeX, 528, 1, 1, smoothPalette[microPattern[i][j]]);
                }
                
                if (j == 2 && microPattern[i][j] != microPattern[next_i][j])
                {
                    scrSpriteColored(s41_MicroPatterns, 2, placeX, 544, 1, 1, smoothPalette[microPattern[i][j]]);
                    scrSpriteColored(s41_MicroPatterns, 2, placeX, 560, 1, 1, smoothPalette[microPattern[i][j]]);
                }
            }
        }
    }
    
    if ((o41_Game.microInterior && o41_Game.shrinkZone != SHRINK_ROOM_AUTO) || o41_Game.microMapCeiling)
    {
        var colorArray;
        
        if (!o41_Game.microMapCeiling)
            colorArray = microPattern;
        else
            colorArray = microPatternCeil;
        
        for (var h = 0; h < 3; h++)
        {
            for (var i = 0; i < 8; i++)
            {
                for (var j = 0; j < 3; j++)
                {
                    var placeX = (h * 512) + (i * 64);
                    
                    if (placeX == 0 && microMapLeft == MICROMAP_PIT && !o41_Game.microInterior)
                        continue;
                    
                    if (placeX >= (room_width - 64) && microMapRight == MICROMAP_PIT && !o41_Game.microInterior)
                        continue;
                    
                    if (j == 1 && colorArray[i][j] != colorArray[i][0])
                    {
                        scrSpriteColored(s41_MicroPatterns, 1, placeX, 80, 1, 1, smoothPalette[colorArray[i][j]]);
                        
                        if (!levelPlan)
                            scrSpriteColored(s41_MicroPatterns, 1, placeX, 208, 1, 1, smoothPalette[colorArray[i][j]]);
                    }
                    
                    if (j == 2 && colorArray[i][j] != colorArray[i][1])
                    {
                        scrSpriteColored(s41_MicroPatterns, 1, placeX, 48, 1, 1, smoothPalette[colorArray[i][j]]);
                        
                        if (!levelPlan)
                            scrSpriteColored(s41_MicroPatterns, 1, placeX, 160, 1, 1, smoothPalette[colorArray[i][j]]);
                    }
                    
                    if (j == 0 && colorArray[i][j] != colorArray[i][2])
                    {
                        if (!levelPlan)
                            scrSpriteColored(s41_MicroPatterns, 1, placeX, 128, 1, 1, smoothPalette[colorArray[i][j]]);
                    }
                }
            }
        }
        
        for (var h = 0; h < 3; h++)
        {
            for (var i = 0; i < 8; i++)
            {
                for (var j = 0; j < 3; j++)
                {
                    var placeX = (h * 512) + (i * 64) + 64;
                    
                    if (placeX == 0 && microMapLeft == MICROMAP_PIT && !o41_Game.microInterior)
                        continue;
                    
                    if (placeX >= (room_width - 128) && microMapRight == MICROMAP_PIT && !o41_Game.microInterior)
                        continue;
                    
                    var next_i = i + 1;
                    
                    if (next_i > 7)
                        next_i = 0;
                    
                    if (j == 0 && colorArray[i][j] != colorArray[next_i][j])
                    {
                        scrSpriteColored(s41_MicroPatterns, 2, placeX, 80, 1, 1, smoothPalette[colorArray[i][j]]);
                        scrSpriteColored(s41_MicroPatterns, 2, placeX, 96, 1, 1, smoothPalette[colorArray[i][j]]);
                        scrSpriteColored(s41_MicroPatterns, 2, placeX, 112, 1, 1, smoothPalette[colorArray[i][j]]);
                        
                        if (!levelPlan)
                            scrSpriteColored(s41_MicroPatterns, 2, placeX, 208, 1, 1, smoothPalette[colorArray[i][j]]);
                    }
                    
                    if (j == 1 && colorArray[i][j] != colorArray[next_i][j])
                    {
                        scrSpriteColored(s41_MicroPatterns, 2, placeX, 48, 1, 1, smoothPalette[colorArray[i][j]]);
                        scrSpriteColored(s41_MicroPatterns, 2, placeX, 64, 1, 1, smoothPalette[colorArray[i][j]]);
                        
                        if (!levelPlan)
                        {
                            scrSpriteColored(s41_MicroPatterns, 2, placeX, 160, 1, 1, smoothPalette[colorArray[i][j]]);
                            scrSpriteColored(s41_MicroPatterns, 2, placeX, 176, 1, 1, smoothPalette[colorArray[i][j]]);
                            scrSpriteColored(s41_MicroPatterns, 2, placeX, 192, 1, 1, smoothPalette[colorArray[i][j]]);
                        }
                    }
                    
                    if (j == 2 && colorArray[i][j] != colorArray[next_i][j])
                    {
                        scrSpriteColored(s41_MicroPatterns, 2, placeX, 0, 1, 1, smoothPalette[colorArray[i][j]]);
                        scrSpriteColored(s41_MicroPatterns, 2, placeX, 16, 1, 1, smoothPalette[colorArray[i][j]]);
                        scrSpriteColored(s41_MicroPatterns, 2, placeX, 32, 1, 1, smoothPalette[colorArray[i][j]]);
                        
                        if (!levelPlan)
                        {
                            scrSpriteColored(s41_MicroPatterns, 2, placeX, 128, 1, 1, smoothPalette[colorArray[i][j]]);
                            scrSpriteColored(s41_MicroPatterns, 2, placeX, 144, 1, 1, smoothPalette[colorArray[i][j]]);
                        }
                    }
                }
            }
        }
    }
}

if (verify(o41_Mini))
{
    if (o41_Mini.debugSpy)
    {
        draw_set_color(c_white);
        
        if (is_array(subLevelNumbers))
        {
            for (var i = 0; i < array_length(subLevelNumbers); i++)
                draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + (8 * i), string(subLevelNumbers[i]));
        }
    }
}
