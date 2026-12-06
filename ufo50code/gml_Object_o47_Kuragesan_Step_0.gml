event_inherited();
time += spawnSide;

if (!landed)
{
    xsp = sin(time / 20) * 0.7;
    ysp = -0.3 + abs(sin(time / 20) * 1.5);
    
    if (ysp > 0.5)
        image_index = 1;
    else
        image_index = 3;
}
else
{
    ysp = approach(ysp, yspmax, ugrav);
}

var _ground = 168;

if ((yy + ysp) > _ground)
{
    yy = _ground;
    ysp = -2.5;
    
    if (!landed)
    {
        with (o47_Control)
            scrSfx(soundKuragesanLand[scrChoose(0, 1, 2)], 40);
        
        landed = true;
        ugrav = 0.05;
        image_speed = 0.5;
    }
    
    if (verify(oPlayer))
        xsp = (oPlayer.x - x) / 100;
    
    bounce++;
    
    if (bounce >= 6)
        event_user(0);
}
