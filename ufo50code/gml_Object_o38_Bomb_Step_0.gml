event_inherited();
t++;

if (t == 6)
{
    image_index = 0;
}
else if (t >= 20)
{
    t = 0;
    image_index = 1;
}

x -= 0.8;
ysp += 0.08;
var jumptest = scrMovGrav(ysp);

if (jumptest == 1)
{
    ysp *= 0.6;
}
else if (jumptest == 2)
{
    if (scrOnScreenEx(64))
    {
        with (o38_Mas)
            scrSfx(soundBombBounce[scrChoose(0, 1, 2)], 50, false, false);
    }
    
    ysp = scrChoose(-1.6, -2.6);
    rot += 90;
    rot = scrWrap(rot, 360);
}

var p = collision_rectangle(x - 2, y - 2, x + 1, y + 1, oPlayer, 0, 0);
var w = instance_place(x, y, oBlockPar);

if (verify(p) || verify(w))
{
    if (scrOnScreenEx(64))
    {
        instance_create(x, y, o38_BombHit);
        scr38_deathAnim(17, true);
    }
    
    instance_destroy();
    exit;
}

if (x < (camera_get_view_x(view_get_camera(0)) - 16))
    instance_destroy();
