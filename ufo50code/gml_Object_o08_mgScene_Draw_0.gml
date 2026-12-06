if (scene == SCENE_EYESPY)
{
    draw_sprite(s08_mgScene, 0, x, y);
    
    if (enemyState == 1)
    {
        draw_sprite(s08_mg8x8, 19, centerX - 8, y);
        draw_sprite(s08_mg8x8, 19, centerX, y);
    }
    else
    {
        draw_sprite(s08_mg8x8, 18, centerX - 8, y);
        draw_sprite(s08_mg8x8, 18, centerX, y);
    }
    
    if (sceneState == 0)
        draw_sprite(s08_mg8x8, 11, drx - 4, dry - 8);
    else
        draw_sprite(s08_mg8x8, 11, dlx, dry - 8);
    
    if (playerToggle)
        draw_sprite(s08_mg4x8, 1, px, py);
    else
        draw_sprite(s08_mg4x8, 0, px, py);
}
else if (scene == SCENE_ALIENS)
{
    draw_sprite(s08_mgScene, 2 + px, x, y);
    
    if (sceneState == 1)
        draw_sprite(s08_mgScene, 4, x, y);
    else if (sceneState == 2)
        draw_sprite(s08_mgScene, 5, x, y);
    
    if (enemyState == 1)
        draw_sprite(s08_mgScene, 6, x, y);
    else if (enemyState == 2)
        draw_sprite(s08_mgScene, 7, x, y);
    else if (enemyState == 3)
        draw_sprite(s08_mgScene, 8, x, y);
    
    if (playerState == 1)
        draw_sprite(s08_mgScene, 9, x, y);
    else if (playerState == 2)
        draw_sprite(s08_mgScene, 10, x, y);
    else if (playerState == 3)
        draw_sprite(s08_mgScene, 11, x, y);
}
else if (scene == SCENE_DROPS)
{
    draw_sprite(s08_mgScene, 12 + playerState, x, y);
    
    if (enemyState > -1)
        draw_sprite(s08_mgScene, 15 + enemyState, x, y);
}
else if (scene == SCENE_DUEL)
{
    draw_sprite(s08_mgScene, 32 + sceneState, x, y);
    
    if (sceneState == 6)
    {
        if (o08_mg_Mas.currScore < 10)
            draw_text(centerX - 8, centerY, "0" + string(o08_mg_Mas.currScore));
        else
            draw_text(centerX - 8, centerY, string(o08_mg_Mas.currScore));
    }
}
else if (scene == SCENE_STRIKE)
{
    if (sceneState == 2)
    {
        draw_sprite(s08_mgScene, 40, px, y);
        
        if (enemyToggle)
            draw_sprite(s08_mg8x8, 21, ex, dly - 8);
        else
            draw_sprite(s08_mg8x8, 20, ex, dly - 8);
    }
    else if (sceneState == 1)
    {
        draw_sprite(s08_mgScene, 40, px, y);
        draw_sprite(s08_mg8x8, 22, ex, dly - 8);
    }
    else
    {
        draw_sprite(s08_mgScene, 39, px, y);
        
        if (enemyToggle)
            draw_sprite(s08_mg8x8, 21, ex, dly - 8);
        else
            draw_sprite(s08_mg8x8, 20, ex, dly - 8);
    }
}
else if (scene == SCENE_DEFEND)
{
    draw_sprite(s08_mgScene, 41, x, y);
}
else if (scene == SCENE_MUGS)
{
    for (var i = 0; i < 4; i++)
    {
        draw_sprite_part(s08_mgScene, 42 + pmug[i], 0, 8 * i, 24, 32, x, y + (8 * i));
        draw_sprite_part(s08_mgScene, 42 + emug[i], 0, 8 * i, 24, 32, x + 24, y + (8 * i));
    }
}
else if (scene == SCENE_SEARCH)
{
    if (sceneState == 1)
        draw_sprite(s08_mgScene, 48, x, y);
    else
        draw_sprite(s08_mg8x8, 23, px, py);
    
    if (sceneState == 1)
        draw_sprite(s08_mg8x8, 37, ex, ey);
    else if (enemyToggle)
        draw_sprite(s08_mg8x8, 25, ex, ey);
    else
        draw_sprite(s08_mg8x8, 24, ex, ey);
}
else if (scene == SCENE_FIND)
{
    var img = 26;
    
    for (var j = 0; j < 4; j++)
    {
        for (var i = 0; i < 6; i++)
        {
            if (grid[i + (j * 6)] == 0)
            {
                if (i == px && j == py)
                    img = 27;
                else
                    img = 26;
            }
            else if (i == ex && j == ey)
            {
                img = 28;
            }
            else if (i == px && j == py)
            {
                if (ex > i && ey < j)
                    img = 29;
                else if (ex > i && ey > j)
                    img = 30;
                else if (ex < i && ey > j)
                    img = 31;
                else if (ex < i && ey < j)
                    img = 32;
                else if (ex == i && ey < j)
                    img = 1;
                else if (ex == i && ey > j)
                    img = 2;
                else if (ex < i && ey == j)
                    img = 3;
                else if (ex > i && ey == j)
                    img = 4;
            }
            else if (ex > i && ey < j)
            {
                img = 33;
            }
            else if (ex > i && ey > j)
            {
                img = 34;
            }
            else if (ex < i && ey > j)
            {
                img = 35;
            }
            else if (ex < i && ey < j)
            {
                img = 36;
            }
            else if (ex == i && ey < j)
            {
                img = 5;
            }
            else if (ex == i && ey > j)
            {
                img = 6;
            }
            else if (ex < i && ey == j)
            {
                img = 7;
            }
            else if (ex > i && ey == j)
            {
                img = 8;
            }
            
            draw_sprite(s08_mg8x8, img, x + (i * 8), y + (j * 8));
        }
    }
}
else if (scene == SCENE_STEP)
{
    draw_sprite(s08_mgScene, 49 + px, x, y);
    draw_sprite(s08_mg8x8, 38, ex, dly - 4);
}
else if (scene == SCENE_HEARTS)
{
    if (sceneState == 0)
    {
        var img = 0;
        
        for (var j = 0; j < 4; j++)
        {
            for (var i = 0; i < 6; i++)
            {
                img = 45 + grid[i + (j * 6)];
                draw_sprite(s08_mg8x8, img, x + (i * 8), y + (j * 8));
            }
        }
    }
    else if (sceneState != 3)
    {
        var img = 26;
        
        for (var j = 0; j < 4; j++)
        {
            for (var i = 0; i < 6; i++)
            {
                if (grid[i + (j * 6)] < 10)
                {
                    if (i == px && j == py)
                        img = 27;
                    else
                        img = 26;
                }
                else
                {
                    img = 45 + (grid[i + (j * 6)] - 10);
                    
                    if (sceneState == 2)
                    {
                        if (img == 50)
                            img = 51;
                    }
                }
                
                if (sceneState == 2)
                {
                    if (img == 51)
                        draw_sprite(s08_mg8x8, img, x + (i * 8), y + (j * 8));
                }
                else
                {
                    draw_sprite(s08_mg8x8, img, x + (i * 8), y + (j * 8));
                }
            }
        }
    }
}
