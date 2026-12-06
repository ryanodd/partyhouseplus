scrGetInput(0);

if (t++ >= 4)
    t = 0;

if (iframes > 0)
    iframes--;

if (holdLeft)
    face = -1;
else if (holdRight)
    face = 1;

if (holdLeft)
    xsp -= acc;
else if (holdRight)
    xsp += acc;
else
    xsp *= dec;

if (holdUp)
    ysp -= acc;
else if (holdDown)
    ysp += acc;
else
    ysp *= dec;

xsp = clamp(xsp, -1.5, 1.5);
ysp = clamp(ysp, -1.5, 1.5);
xx += xsp;
yy += ysp;

if (xx < (camera_get_view_x(view_get_camera(0)) + 8))
{
    xx = camera_get_view_x(view_get_camera(0)) + 8;
    xsp = 0;
}
else if (xx >= ((camera_get_view_x(view_get_camera(0)) + 384) - 8))
{
    xx = (camera_get_view_x(view_get_camera(0)) + 384) - 8;
    xsp = 0;
}

if (yy < (camera_get_view_y(view_get_camera(0)) + 8))
{
    yy = camera_get_view_y(view_get_camera(0)) + 8;
    ysp = 0;
}
else if (yy >= ((camera_get_view_y(view_get_camera(0)) + 216) - 8))
{
    yy = (camera_get_view_y(view_get_camera(0)) + 216) - 8;
    ysp = 0;
}

if (xsp < 0)
    x = ceil(xx);
else
    x = floor(xx);

if (ysp < 0)
    y = ceil(yy);
else
    y = floor(yy);

for (var i = 5; i > 0; i--)
{
    xt[i] = xt[i - 1];
    yt[i] = yt[i - 1];
}

xt[0] = x;
yt[0] = y;
var fragment = instance_place(x, y, o24_SoulFragment);

if (verify(fragment))
{
    if (fragment.state == 1)
    {
        with (o24_Mas)
            scrSfx(soundFragmentCollect, 70);
        
        iframes = 30;
        fragment.image_speed = 1;
        fragment.state = 2;
    }
}

if (iframes == 0)
{
    if (place_meeting(x, y, o24_eSoulGuard) || place_meeting(x, y, o24_eSoulTracker) || place_meeting(x, y, o24_eSoulWorm) || place_meeting(x, y, o24_eSoulWormTail) || place_meeting(x, y, o24_eFlameshot) || place_meeting(x, y, o24_eBullet9))
    {
        with (o24_Mas)
        {
            scrSfx(soundSoulDie, 80);
            t = 0;
            state = 9;
        }
        
        var die = scrFX(s24_PlayerSoulDead, 0.1, x, y);
        die.image_xscale = face;
        die.depth = depth;
        instance_destroy();
    }
}
