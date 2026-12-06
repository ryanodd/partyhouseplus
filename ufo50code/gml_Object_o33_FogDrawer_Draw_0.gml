with (o33_Game)
{
    if (state == STATE_PLAY || state == STATE_MATCH_OVER)
    {
        if (fogMargin > 0)
        {
            fogAlphaTimer++;
            
            if (fogAlphaTimer == 48)
            {
                fogAlphaTimer = 0;
                
                if (state == STATE_PLAY)
                {
                    fogAlpha++;
                    
                    if (fogAlpha >= array_length(FOG_ALPHA))
                        fogAlpha = array_length(FOG_ALPHA) - 1;
                }
                else
                {
                    fogAlpha--;
                    
                    if (fogAlpha < 0)
                        fogAlpha = 0;
                }
            }
            
            for (var i = 0; i < room_width; i += 32)
            {
                for (var j = 0; j < room_height; j += 32)
                {
                    if (!point_in_rectangle(i, j, fogMargin, fogMargin, room_width - fogMargin - 1, room_height - fogMargin - 1))
                    {
                        var img = 0;
                        
                        if (i == (fogMargin - 32) && j >= fogMargin && j < (room_height - fogMargin))
                            img = 1;
                        
                        if (i == (room_width - fogMargin) && j >= fogMargin && j < (room_height - fogMargin))
                            img = 3;
                        
                        if (j == (fogMargin - 32) && i >= fogMargin && i < (room_width - fogMargin))
                            img = 4;
                        
                        if (j == (room_height - fogMargin) && i >= fogMargin && i < (room_width - fogMargin))
                            img = 2;
                        
                        with (other)
                            draw_sprite_ext(s33_Fog, img, i, j, 1, 1, 0, global.palette[o33_Game.FOG_COLOR], o33_Game.FOG_ALPHA[o33_Game.fogAlpha]);
                    }
                }
            }
        }
    }
}
