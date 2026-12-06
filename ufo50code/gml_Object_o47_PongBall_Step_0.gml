if (!verify(oPlayer))
    exit;

if (starting)
    time++;

var target = instance_place(xx + xsp, yy, o47_PongBlock);

if (verify(target))
{
    while (true)
    {
        if (!place_meeting(xx + sign(xsp), yy, o47_PongBlock))
        {
            xx += sign(xsp);
            
            if (xsp == 0)
                break;
        }
        else
        {
            break;
        }
    }
    
    with (target)
        event_user(0);
    
    xsp *= -1;
}

target = instance_place(xx, yy + ysp, o47_PongBlock);

if (verify(target))
{
    while (true)
    {
        if (!place_meeting(xx, yy + ysp, o47_PongBlock))
        {
            yy += sign(ysp);
            
            if (ysp == 0)
                break;
        }
        else
        {
            break;
        }
    }
    
    with (target)
        event_user(0);
    
    ysp *= -1;
}

if (yy > (oPlayer.y - (ballsize / 2) - 2) && ysp > 0)
{
    if (abs(oPlayer.x - xx) < 22)
    {
        with (o47_Control)
            scrSfx(soundPongBallBounce, 50);
        
        if (yy < (oPlayer.y + 8))
            ysp = -ballspeed;
        
        if (sign(oPlayer.x - xx) != 0)
            xsp = ballspeed * -sign(oPlayer.x - xx);
    }
}

if ((xx + xsp) > (room_width - (ballsize / 2)))
{
    xsp *= -1;
    xx = room_width - (ballsize / 2);
}
else if ((xx + xsp) < (ballsize / 2))
{
    xsp *= -1;
    xx = ballsize / 2;
}

if ((yy + ysp) < (ballsize / 2))
{
    ysp *= -1;
    yy = ballsize / 2;
}
else if ((yy + ysp) > 200)
{
    ysp *= -1;
    yy = 200;
    
    with (o47_PongBlock)
        instance_destroy();
    
    instance_destroy();
}
else if (!instance_exists(o47_PongBlock) && !starting)
{
    breaktimer++;
    xsp *= 0.9;
    ysp *= 0.9;
    
    if (breaktimer > 40)
    {
        xx += (((room_width / 2) - xx) / 20);
        yy += ((120 - yy) / 20);
        coinspeed = 1/3;
    }
    
    if (hitstun)
        hitstun--;
    
    if (breaktimer == 120)
    {
        with (o47_Control)
            scrSfx(soundPongBallCrack, 80);
        
        image_index = 1;
        hitstun = 3;
    }
    
    if (breaktimer > 180)
    {
        with (o47_Control)
            scrSfx(soundPongBallBreak, 80);
        
        instance_create(x, y, o47_CreditCoin);
        var deb = instance_create(x, y, o47_Debris);
        
        with (deb)
        {
            sprite_index = s47_PongBall;
            image_speed = 0;
            image_index = 2;
            direction = 135;
        }
        
        deb = instance_create(x, y, o47_Debris);
        
        with (deb)
        {
            sprite_index = s47_PongBall;
            image_speed = 0;
            image_index = 3;
            direction = 45;
        }
        
        instance_destroy();
        exit;
    }
}

xx += xsp;
yy += ysp;

if (!instance_exists(o47_PongBlock))
{
    x = round(xx) + (sin(breaktimer / 20) * 4);
    y = round(yy) + (sin(breaktimer / 10) * 4);
}
else
{
    x = round(xx);
    y = round(yy);
}

coinindex += coinspeed;
coinindex %= 2;
