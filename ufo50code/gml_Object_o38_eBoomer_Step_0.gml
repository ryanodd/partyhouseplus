event_inherited();

if (!active)
    exit;

if (state == 0)
{
    if (t-- <= 0)
    {
        if (shotDly > 0)
            shotDly--;
        
        if (instance_exists(oPlayer))
        {
            if (oPlayer.x < x)
                face = -1;
            else
                face = 1;
        }
        
        ysp = -3.2;
        image_index = 1;
        xsp = 0;
        smallhop = false;
        
        if (scrIRandomRange(0, 2) != 0)
        {
            dir = scrChoose(-1, 1);
            
            repeat (2)
            {
                dir *= -1;
                
                if (!place_meeting(x + (16 * dir), y - 16, oBlockPar) && !place_meeting(x + (16 * dir), y, oBlockPar) && place_meeting(x + (16 * dir), y + 16, oBlockPar))
                {
                    if (dir == face)
                        image_index = 3;
                    else
                        image_index = 4;
                    
                    ysp = -1.85;
                    xsp = 0.432 * dir;
                    smallhop = true;
                    break;
                }
            }
        }
        
        state = 5;
    }
}
else if (state == 5)
{
    if (ysp >= 0)
    {
        if (!shot && !smallhop && shotDly == 0)
        {
            var p = collision_circle(x, y, 128, oPlayer, 0, 0);
            
            if (verify(p))
            {
                if (abs((y - p.y) < 64))
                {
                    with (o38_Mas)
                        scrSfx(soundBoomerShoot, 50, false, false);
                    
                    shot = true;
                    var bdir = round(point_direction(x, y, p.x, p.y) / 15) * 15;
                    var bspd = point_distance(x, y, p.x, p.y) * 0.025;
                    bspd = clamp(bspd, 1.5, 3);
                    var xb = x + lengthdir_x(8, bdir);
                    var yb = y + lengthdir_y(8, bdir);
                    bul = instance_create(xb, yb, o38_Boomerang);
                    bul.dir = bdir;
                    bul.spd = bspd;
                    bul.dec = bspd / 90;
                    bul.face = face;
                    bul.dad = id;
                }
            }
        }
        else
        {
            smallhop = true;
        }
    }
    
    scrMovX(xsp);
    ysp += 0.1;
    
    if (ysp > 0)
        image_index = 2;
    
    var jumptest = scrMovGrav(ysp);
    
    if (jumptest == 1)
    {
        ysp = 0;
    }
    else if (jumptest == 2)
    {
        image_index = 0;
        x = (round((x - 8) / 16) * 16) + 8;
        xx = x;
        t = scrChoose(8, 16);
        state = 0;
    }
}
