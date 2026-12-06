if (!trig)
{
    var p = instance_place(x, y, oPlayer);
    
    if (p)
    {
        if (!instance_exists(o19_Mas))
            exit;
        
        if (o19_Mas.stateTrans == 0)
        {
            if (dir[num] == 0)
            {
                if (p.x > x)
                {
                    trig = true;
                    
                    with (p)
                        scrInputClear();
                    
                    p.holdRight = true;
                }
            }
            else if (dir[num] == 1)
            {
                if (p.y < (y + 16))
                {
                    trig = true;
                    
                    with (p)
                        scrInputClear();
                    
                    p.holdUp = true;
                }
            }
            else if (dir[num] == 2)
            {
                if (p.x < (x + 16))
                {
                    trig = true;
                    
                    with (p)
                        scrInputClear();
                    
                    p.holdLeft = true;
                }
            }
            else if (dir[num] == 3)
            {
                if (p.y > y)
                {
                    trig = true;
                    
                    with (p)
                        scrInputClear();
                    
                    p.holdDown = true;
                }
            }
            
            if (trig)
            {
                scrSfx(o19_Mas.soundTransition, 80);
                p.inputActive = false;
                o19_Mas.stateTrans = 1;
                o19_Mas.dirTrans = dir[num];
                
                with (o19__enemyPar)
                    instance_destroy();
                
                with (o19_bullet1)
                    instance_destroy();
                
                if (num == 10)
                {
                    o19_Mas.modeTrans = 0;
                }
                else
                {
                    global.g19_xspawn = xx[num];
                    global.g19_yspawn = yy[num];
                    global.g19_spawndir = dir[num];
                    global.g19_spawnroom = nextroom[num];
                    o19_Mas.modeTrans = 1;
                }
            }
        }
    }
}
