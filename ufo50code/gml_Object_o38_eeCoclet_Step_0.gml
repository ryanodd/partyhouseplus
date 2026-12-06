event_inherited();

if (!active)
    exit;

if (life == -1)
{
    if (tInit++ >= 30)
    {
        life = 1;
        damageValue = 1;
    }
}

sin1 += 24;

if (sin1 >= 360)
    sin1 -= 360;

var sadd1 = dsin(sin1) * 0.7;
sin2 += 5;

if (sin2 >= 360)
    sin2 -= 360;

var sadd2 = dsin(sin2) * 0.3;

if (state == 0)
{
    scrMovY(sadd1 + sadd2);
    
    if (t-- <= 0)
    {
        t = scrIRandomRange(3, 9) * 10;
        spd = scrChoose(0.8, 1.2);
        dir = scrIRandomRange(0, 17) * 20;
        xsp = lengthdir_x(spd, dir);
        ysp = lengthdir_y(spd, dir);
        state++;
    }
}
else if (state == 1)
{
    scrMovX(xsp);
    
    if (place_meeting(x + xsp, y, oBlockPar))
        xsp *= -1;
    
    scrMovY(ysp + sadd1 + sadd2);
    
    if (place_meeting(x, y + ysp, oBlockPar))
        ysp *= -1;
    
    if (t-- <= 0)
    {
        t = scrIRandomRange(2, 5) * 10;
        state = 0;
    }
}

if (x < (camera_get_view_x(view_get_camera(0)) - 32) || x > (camera_get_view_x(view_get_camera(0)) + 384 + 32))
    instance_destroy();
