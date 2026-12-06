if (!active)
    exit;

if (t-- <= 0)
{
    t = spawnRate + scrChoose(-60, 0, 60);
    var p = collision_rectangle(x, y, xmax, ymax, o24_Player, 0, 0);
    
    if (verify(p) && instance_number(o24_eFool) < 5)
    {
        var sideblock = 0;
        
        if (p.x < (camera_get_view_x(view_get_camera(0)) + 48))
            sideblock = 1;
        else if (p.x > ((camera_get_view_x(view_get_camera(0)) + 384) - 48))
            sideblock = 2;
        
        if (collision_rectangle(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), camera_get_view_x(view_get_camera(0)) + 384, camera_get_view_y(view_get_camera(0)) + 216, o24_eSPoint, 0, 0) && scrIRandomRange(0, 2) > 0 && !pmid)
        {
            var num = 0;
            var stot = instance_number(o24_eSPoint);
            var slist;
            
            for (var i = 0; i < stot; i++)
            {
                var spoint = instance_find(o24_eSPoint, i);
                
                if (collision_rectangle(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), camera_get_view_x(view_get_camera(0)) + 384, camera_get_view_y(view_get_camera(0)) + 216, spoint, 0, 0) && spoint.image_xscale == 1 && spoint.image_yscale == 1)
                {
                    slist[num] = spoint;
                    num++;
                }
            }
            
            if (num != 0)
            {
                var rrand = scrIRandomRange(0, num - 1);
                
                if (!collision_rectangle((slist[rrand].x + 8) - 24, (slist[rrand].y + 8) - 24, slist[rrand].x + 8 + 24, slist[rrand].y + 8 + 8, oPlayer, 0, 0))
                {
                    var enemy = instance_create(slist[rrand].x + 8, slist[rrand].y + 16, o24_eFool);
                    enemy.dangerous = false;
                    enemy.sprite_index = s24_eFoolPeek;
                    enemy.image_speed = 0;
                    enemy.depth = 60;
                    enemy.state = 50;
                    pmid = true;
                    
                    if (slist[rrand].jump)
                        enemy.jumpSpawn = true;
                }
                else
                {
                    t = 10;
                }
            }
        }
        else
        {
            pmid = false;
            var test = 0;
            
            if (scrIRandomRange(0, 1) == 0)
            {
                if (sideblock != 1)
                    test = scr24_eSpawnSide(-1, o24_eFool);
                
                if (sideblock != 2)
                {
                    if (test == 0)
                        scr24_eSpawnSide(1, o24_eFool);
                }
            }
            else
            {
                if (sideblock != 2)
                    test = scr24_eSpawnSide(1, o24_eFool);
                
                if (sideblock != 1)
                {
                    if (test == 0)
                        scr24_eSpawnSide(-1, o24_eFool);
                }
            }
        }
    }
}
