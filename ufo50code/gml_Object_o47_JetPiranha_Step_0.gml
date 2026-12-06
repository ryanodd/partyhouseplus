event_inherited();

if (!verify(oPlayer))
    exit;

time++;

if (hit)
{
    if (!active)
        active = -99;
}

if ((!active && x > 16 && x < (room_width - 16)) || active == -99)
{
    ysp = sin(time / 10) * 0.5;
    
    if (spawnSide == -1)
    {
        if (abs(oPlayer.x - x) < 16 || active == -99)
        {
            active = 1;
            dir2p = 270 + (-spawnSide * 20);
            xsp *= 0.75;
            ysp = -2.5;
            ugrav = 0.1;
            image_index = 1;
        }
    }
    else if (abs(oPlayer.x - x) < 128 || active == -99)
    {
        active = 1;
        dir2p = 270;
        xsp *= 0.75;
        ysp = -2.5;
        ugrav = 0.1;
        image_index = 1;
    }
}
else if (active)
{
    if (!plunge)
    {
        if (ysp >= 0.5)
        {
            plunge = true;
            image_index = 2;
            ysp = lengthdir_y(5, dir2p);
            xsp = lengthdir_x(5, dir2p);
        }
    }
}

var _ground = 168;

if ((yy + ysp) >= _ground)
{
    xsp = lerp(xsp, -3, 0.2);
    ysp = 0;
    yy = _ground;
    y = yy;
    
    if (!stuck)
    {
        with (o47_Control)
            scrSfx(soundJetPiranhaLand, 40);
        
        stuck = true;
        var _fx = scrFX(s47_WhaleSplash, 0.2, x, y);
        _fx.depth = -100;
        image_speed = 0;
        image_index = 3;
        hp = 1;
    }
}
