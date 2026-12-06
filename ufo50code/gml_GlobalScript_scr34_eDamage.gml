function scr34_eDamage(arg0, arg1)
{
    if (arg0.life > 1)
    {
        with (arg0)
        {
            life--;
            dFlash = 5;
        }
    }
    else
    {
        var oIndex = arg0.object_index;
        
        if (arg0.deathType == 0)
        {
            scrSfx(sfx_die03, 40, false, false);
            var xOCen = arg0.x + arg0.xCenter;
            var yOCen = arg0.y + arg0.yCenter;
            var powerUpSpawn = false;
            global.g34_killStreak++;
            global.g34_totalKills++;
            
            if ((global.g34_killStreak % 3) == 0 && instance_number(o34_PowerUp) == 0)
            {
                var pnum = instance_number(o34_Player);
                
                for (i = 0; i < pnum; i++)
                {
                    if (instance_find(o34_Player, i).powerLevel < 2)
                    {
                        powerUpSpawn = true;
                        break;
                    }
                }
                
                if (instance_number(o34_Ghost) > 0)
                    powerUpSpawn = true;
            }
            
            if (arg0.object_index == o34_eFish && camera_get_view_x(view_get_camera(0)) >= 15000)
            {
                var pnum = instance_number(o34_Player);
                
                for (i = 0; i < pnum; i++)
                {
                    if (instance_find(o34_Player, i).powerLevel < 2)
                    {
                        powerUpSpawn = true;
                        break;
                    }
                }
            }
            
            if (powerUpSpawn)
            {
                instance_create(xOCen, yOCen, o34_PowerUp);
            }
            else if (arg0.worth > 0)
            {
                var ghostt = instance_create(xOCen, yOCen, o34_BonusGhost);
                ghostt.worth = arg0.worth;
                
                if (arg0.worth == 50)
                    ghostt.aCol = 0;
                else if (arg0.worth == 100)
                    ghostt.aCol = 2;
                else
                    ghostt.aCol = 4;
            }
            
            var fx = instance_create(xOCen, yOCen, o34_eDead);
            
            if (x < xOCen)
                fx.face = 1;
            else
                fx.face = -1;
            
            if (oIndex == o34_eChops)
            {
                fx.image_index = 0;
            }
            else if (oIndex == o34_eFloats)
            {
                fx.image_index = 1;
            }
            else if (oIndex == o34_eSkips)
            {
                fx.image_index = 2;
            }
            else if (oIndex == o34_eWarps)
            {
                fx.image_index = 3;
            }
            else if (oIndex == o34_eSnake)
            {
                fx.image_index = 4;
            }
            else if (oIndex == o34_eSlime)
            {
                fx.image_index = 5;
            }
            else if (oIndex == o34_eFish)
            {
                fx.image_index = 6;
            }
            else if (oIndex == o34_eBee)
            {
                fx.image_index = 7;
            }
            else if (oIndex == o34_eBog)
            {
                fx.image_index = 9;
            }
            else if (oIndex == o34_eManta)
            {
                fx.image_index = 10;
            }
            else if (oIndex == o34_eKarakasa)
            {
                fx.image_index = 11;
            }
            else if (oIndex == o34_eFishB)
            {
                fx.image_index = 12;
            }
            else if (oIndex == o34_eOctospider)
            {
                fx.image_index = 13;
            }
            else if (oIndex == o34_eGhost)
            {
                fx.image_index = 14;
            }
            else if (oIndex == o34_eRag)
            {
                fx.image_index = 16;
            }
            else if (oIndex == o34_eNoil)
            {
                fx.image_index = 17;
            }
            else if (oIndex == o34_eSnail)
            {
                if (sprite_index == o34_eSnail)
                    fx.image_index = 8;
                else
                    fx.image_index = 15;
            }
        }
        else
        {
            if (instance_exists(o34_Mas))
            {
                if (arg0.worth > 0)
                    o34_Mas.points[arg1] += arg0.worth;
            }
            
            if (arg0.worth > 0 && oIndex != o34_eBullet6)
            {
                var pfx = instance_create(arg0.x, arg0.y, o34_Points);
                pfx.image_index = 2;
            }
        }
        
        with (arg0)
            instance_destroy();
    }
    
    instance_destroy();
}
