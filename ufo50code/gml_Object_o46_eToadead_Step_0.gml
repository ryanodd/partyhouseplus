event_inherited();

if (state < 0)
    exit;

if (tShot > 0)
{
    tShot--;
    
    if (tShot <= 0)
        image_index = 0;
}

if (state == 0)
{
    if (x < (camera_get_view_x(view_get_camera(0)) + 160))
        dir = 1;
    else if (x > (camera_get_view_x(view_get_camera(0)) + 304))
        dir = -1;
    else
        dir = scrChoose(-1, 1);
    
    ysp = scrChoose(-1.5, -2.5, -3.4);
    state = 1;
}
else if (state == 1)
{
    x += dir;
    ysp += 0.1;
    var _timeout = false;
    
    if (x >= 3376)
        _timeout = true;
    
    if (!_timeout)
    {
        if (!place_meeting(x, y + ysp, oBlockPar))
        {
            y += ysp;
        }
        else
        {
            y = floor(y);
            
            while (!place_meeting(x, y + 1, oBlockPar))
                y++;
            
            state = 0;
        }
    }
    else
    {
        y += ysp;
    }
}

if (!photoed)
{
    if (t++ == 60)
    {
        if (instance_number(o46_eBullet4) < 6)
        {
            if (verify(o46_Mas))
                scrSfx(o46_Mas.soundToadedShot, 45);
            
            t = 0;
            image_index = 1;
            tShot = 15;
            var bul = instance_create(x - 16, y, o46_eBullet4);
            bul.direction = 180 + scrChoose(-45, -15, 15, 45);
            bul.speed = 1;
            bul.image_speed = 0.25;
        }
        else
        {
            t = 30;
        }
    }
}

if (!global.halfTime)
    x++;

if (y > (camera_get_view_y(view_get_camera(0)) + 256))
    instance_destroy();
