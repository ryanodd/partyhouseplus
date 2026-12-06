event_inherited();

if (shot < 3)
{
    if (ySpeed > 0.3)
    {
        if (tShot++ == 15)
        {
            tShot = 0;
            shot++;
            var p = scr34_playerfind(x, y);
            
            if (p != -1 && instance_number(o34_eBullet6) < 6)
            {
                var shotDir = round(point_direction(x, y, p.x, p.y) / 20) * 20;
                var bullet = instance_create(x + 8.485281374238571, y + 8 + -8.485281374238571, o34_eBullet6);
                bullet.direction = shotDir;
                bullet.speed = 0;
            }
        }
    }
}
