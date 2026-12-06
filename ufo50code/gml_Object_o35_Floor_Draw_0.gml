with (o35_WallL)
    visible = true;

with (o35_WallR)
    visible = true;

for (var i = 3; i >= 0; i--)
{
    for (var f = 0; f < 3; f++)
    {
        if (frameAt[i][f] != -1 && spriteAt[i][f] != -1)
        {
            if (f == 1)
            {
                draw_sprite(spriteAt[i][f], frameAt[i][f], x, y);
                
                if ((spriteAt[i][min(f + 1, 2)] != spriteAt[i][f] || spriteAt[i][max(f - 1, 0)] != spriteAt[i][f]) && frameAt[i][f] >= 4)
                {
                    var _fwd = spriteAt[min(i + 1, 3)][f] == spriteAt[i][f];
                    
                    switch (i)
                    {
                        case 0:
                            if (spriteAt[i][max(f - 1, 0)] != spriteAt[i][f])
                                draw_sprite_part(spriteAt[i][f], frameAt[i][f] - 4, 0, 0, 64 + (_fwd * 16), 112, x, y);
                            
                            if (spriteAt[i][min(f + 1, 2)] != spriteAt[i][f])
                                draw_sprite_part(spriteAt[i][f], frameAt[i][f] - 4, 192 - (_fwd * 16), 0, 64 + (_fwd * 16), 112, (x + 64 + 96 + 32) - (_fwd * 16), y);
                            
                            break;
                        
                        case 1:
                            if (spriteAt[i][max(f - 1, 0)] != spriteAt[i][f])
                                draw_sprite_part(spriteAt[i][f], frameAt[i][f] - 4, 64, 0, 32 + (_fwd * 16), 112, x + 64, y);
                            
                            if (spriteAt[i][min(f + 1, 2)] != spriteAt[i][f])
                                draw_sprite_part(spriteAt[i][f], frameAt[i][f] - 4, 160 - (_fwd * 16), 0, 32 + (_fwd * 16), 112, (x + 64 + 96) - (_fwd * 16), y);
                            
                            break;
                        
                        case 2:
                            if (spriteAt[i][max(f - 1, 0)] != spriteAt[i][f])
                                draw_sprite_part(spriteAt[i][f], frameAt[i][f] - 4, 0, 0, 112 + (_fwd * 16), 112, x, y);
                            
                            if (spriteAt[i][min(f + 1, 2)] != spriteAt[i][f])
                                draw_sprite_part(spriteAt[i][f], frameAt[i][f] - 4, 144 - (_fwd * 16), 0, 128, 112, (x + 128 + 16) - (_fwd * 16), y);
                            
                            break;
                    }
                }
                
                if (spriteAt[min(i + 1, 3)][f] != spriteAt[i][f])
                {
                    switch (i)
                    {
                        case 0:
                            draw_sprite_part(spriteAt[i][f], frameAt[i][f] + 4, 64, 0, 128, 112, x + 64, y);
                            break;
                        
                        case 1:
                            draw_sprite_part(spriteAt[i][f], frameAt[i][f] + 4, 96, 0, 64, 112, x + 96, y);
                            break;
                        
                        case 2:
                            draw_sprite_part(spriteAt[i][f], frameAt[i][f] + 4, 112, 0, 32, 112, x + 112, y);
                            break;
                    }
                }
            }
            else if (f == 0)
            {
                draw_sprite_part(spriteAt[i][f], frameAt[i][f], 0, 0, 128, 112, x, y);
                
                switch (i)
                {
                    case 0:
                        if (spriteAt[min(i + 1, 3)][f] == spriteAt[i][f])
                        {
                            draw_sprite_part(spriteAt[i][f], frameAt[i][f], 0, 88, 128, 112, x + 8, y + 64);
                            draw_sprite_part(spriteAt[i][f], frameAt[i][f], 0, 88, 128, 112, x + 24, y + 64);
                        }
                        
                        break;
                    
                    case 1:
                        if (spriteAt[min(i + 1, 3)][f] != spriteAt[i][f])
                            draw_sprite_part(spriteAt[i][f], frameAt[i][f] - 4, 96, 0, 48, 112, x + 16, y);
                        
                        break;
                }
            }
            else if (f == 2)
            {
                draw_sprite_part(spriteAt[i][f], frameAt[i][f], 128, 0, 128, 112, x + 128, y);
                
                switch (i)
                {
                    case 0:
                        if (spriteAt[min(i + 1, 3)][f] == spriteAt[i][f])
                        {
                            draw_sprite_part(spriteAt[i][f], frameAt[i][f], 128, 88, 128, 112, (x + 128) - 8, y + 64);
                            draw_sprite_part(spriteAt[i][f], frameAt[i][f], 128, 88, 128, 112, (x + 128) - 24, y + 64);
                        }
                        
                        break;
                    
                    case 1:
                        if (spriteAt[min(i + 1, 3)][f] != spriteAt[i][f])
                            draw_sprite_part(spriteAt[i][f], frameAt[i][f] - 4, 112, 0, 48, 112, x + 128 + 64, y);
                        
                        break;
                }
            }
        }
    }
}

with (o35__Enemy)
    draw_sprite(s35_eShadow, 0, x, y + z);
