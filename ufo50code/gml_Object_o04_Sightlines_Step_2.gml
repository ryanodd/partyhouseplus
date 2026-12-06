if (!ver(o04_Liz))
    exit;

if (o04_Liz.sense)
{
    o04_Liz.sense = false;
    
    with (o04_LandFlash)
        instance_destroy();
    
    with (o04_Liz.spottedBy)
    {
        if (!blocked)
        {
            centerX = x;
            centerY = y;
            
            if (object_index == o04_EnemyCroc)
            {
                if (moveDirection == LEFT)
                    centerX -= 8;
                
                if (moveDirection == RIGHT)
                    centerX += 8;
                
                if (moveDirection == DOWN)
                    centerY += 8;
                
                if (moveDirection == UP)
                    centerY -= 8;
            }
            
            sX = (floor(centerX / 16) * 16) + 8;
            sY = (floor(centerY / 16) * 16) + 8;
            
            if (moveDirection == DOWN)
            {
                sY += 16;
                
                for (i = sY; i <= 192; i += 16)
                {
                    for (j = -1; j <= 1; j++)
                    {
                        if (!collision_line(sX + (16 * j), sY, sX + (16 * j), i, o04__Wall, false, true))
                        {
                            if (o04_Liz.spottedBy == o04_Enemy)
                                scr04_FlashLand((sX + (16 * j)) - 8, i - 8, -1);
                            else
                                scr04_FlashLand((sX + (16 * j)) - 8, i - 8, 32);
                        }
                    }
                }
            }
            
            if (moveDirection == UP)
            {
                sY -= 16;
                
                for (i = sY; i >= 0; i -= 16)
                {
                    for (j = -1; j <= 1; j++)
                    {
                        if (!collision_line(sX + (16 * j), sY, sX + (16 * j), i, o04__Wall, false, true))
                        {
                            if (o04_Liz.spottedBy == o04_Enemy)
                                scr04_FlashLand((sX + (16 * j)) - 8, i - 8, -1);
                            else
                                scr04_FlashLand((sX + (16 * j)) - 8, i - 8, 32);
                        }
                    }
                }
            }
            
            if (moveDirection == LEFT)
            {
                sX -= 16;
                
                for (i = sX; i >= 0; i -= 16)
                {
                    for (j = -1; j <= 1; j++)
                    {
                        if (!collision_line(sX, sY + (16 * j), i, sY + (16 * j), o04__Wall, false, true))
                        {
                            if (o04_Liz.spottedBy == o04_Enemy)
                                scr04_FlashLand(i - 8, (sY + (16 * j)) - 8, -1);
                            else
                                scr04_FlashLand(i - 8, (sY + (16 * j)) - 8, 32);
                        }
                    }
                }
            }
            
            if (moveDirection == RIGHT)
            {
                sX += 16;
                
                for (i = sX; i <= 384; i += 16)
                {
                    for (j = -1; j <= 1; j++)
                    {
                        if (!collision_line(sX, sY + (16 * j), i, sY + (16 * j), o04__Wall, false, true))
                        {
                            if (o04_Liz.spottedBy == o04_Enemy)
                                scr04_FlashLand(i - 8, (sY + (16 * j)) - 8, -1);
                            else
                                scr04_FlashLand(i - 8, (sY + (16 * j)) - 8, 32);
                        }
                    }
                }
            }
        }
    }
}

with (o04_LandFlash)
{
    var land = instance_position(x + 8, y + 8, o04__Land);
    
    if (!ver(land))
        land = instance_position(x + 8, y + 8, o04_Water);
    
    if (ver(land))
    {
        if (land.object_index == o04_LandGrass)
        {
            sprite_index = s04_LandGrassHighlight;
            image_index = land.image_index;
        }
        else if (land.object_index == o04_LandRock)
        {
            sprite_index = s04_LandRockHighlight;
        }
        else if (land.object_index == o04_LandSand)
        {
            sprite_index = s04_LandSandHighlight;
        }
        else if (land.object_index == o04_LandSwamp || land.object_index == o04_LandSwampDried)
        {
            sprite_index = s04_LandSwampHighlight;
        }
        else if (land.object_index == o04_Water)
        {
            if (land.sprite_index == s04_Water)
                sprite_index = s04_WaterHighlight;
            
            if (land.sprite_index == s04_WaterTop)
                sprite_index = s04_WaterTopHighlight;
            
            image_index = land.image_index;
        }
    }
}
