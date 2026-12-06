event_inherited();

if (!active)
    exit;

if (state == 0)
{
    if (t++ == 5)
    {
        t = 0;
        image_index = (image_index + 1) % 2;
        
        if (place_meeting(x + (6 * face), y, oBlockPar) || !place_meeting(x + (14 * face), y + 8, oBlockPar))
            face *= -1;
        
        x += (face * 4);
        
        if (scrIRandomRange(0, 8) == 0)
        {
            t = scrChoose(30, 50);
            state++;
            exit;
        }
        
        if (tCool > 0)
        {
            tCool--;
        }
        else if (verify(oPlayer) && !place_meeting(x - 16, y, oBlockPar))
        {
            if (oPlayer.y < y && point_distance(x, y, oPlayer.x, oPlayer.y) < 96)
            {
                image_index = 2;
                state = 5;
            }
        }
    }
}
else if (state == 1)
{
    if (t-- == 0)
        state = 0;
}
else if (state == 5)
{
    if (t++ == 30)
    {
        t = 0;
        image_index = 3;
        
        if (verify(oPlayer))
        {
            with (o38_Mas)
                scrSfx(soundTankShoot, 50, false, false);
            
            var bdir = round(point_direction(x, y, oPlayer.x, oPlayer.y) / 15) * 15;
            
            if (bdir > 180)
            {
                if (bdir < 270)
                    bdir = 180;
                else
                    bdir = 0;
            }
            
            var _x = x + lengthdir_x(4, bdir);
            var _y = y + lengthdir_y(4, bdir);
            var bul = instance_create(_x, _y, o38_Bullet03);
            bul.direction = bdir;
            bul.speed = 1;
        }
        
        state = 6;
    }
}
else if (state == 6)
{
    if (t++ == 30)
    {
        t = 0;
        image_index = 0;
        tCool = 8;
        state = 0;
    }
}
