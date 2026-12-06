if (activeState == STATE_INACTIVE)
    exit;

if (activeState == STATE_FROZEN)
    exit;

if (state == 0)
{
    var slasher = instance_create(x + 320, camera_get_view_y(view_get_camera(0)) - 96, o24_eSlasher);
    
    with (slasher)
    {
        activeState = STATE_ACTIVE;
        yLow = other.yLow;
        state = 20;
        visible = true;
    }
    
    invincible = 0;
    state = 10;
}
else if (state == 10)
{
    if (t-- <= 0)
    {
        t = 0;
        xsp = 0;
        ysp = 0;
        xAim = 0;
        
        if (instance_exists(oPlayer))
        {
            if (oPlayer.x < (x + (128 * face)))
                xAim = -64;
            else
                xAim = 64;
        }
        
        tAnim = 0;
        image_index = 1;
        hoverState = 0;
        state = 20;
    }
}
else if (state == 20)
{
    tAnim += (1 - (1.5 * ysp));
    
    if (tAnim >= 10)
    {
        tAnim = 0;
        
        if (image_index == 1)
            image_index = 2;
        else
            image_index = 1;
    }
    
    if (instance_exists(o24_Player))
    {
        if (o24_Player.x < x)
            face = -1;
        else
            face = 1;
    }
    
    if (xAim != 0)
    {
        var xDrain = xAim * 0.05;
        xAim -= xDrain;
        xx += xDrain;
        
        if (xAim < 0)
            x = ceil(xx);
        else
            x = floor(xx);
        
        if (abs(xAim) < 0.1)
            xAim = 0;
    }
    
    if (hoverState == 0)
    {
        var ydist = y - yHigh;
        
        if (ydist >= 24)
            ysp -= 0.05;
        else
            ysp += 0.05;
        
        yy += ysp;
        
        if (yy <= yHigh)
        {
            yy = yHigh;
            ysp = 0;
            hoverState++;
        }
    }
    
    if (hoverState == 1)
    {
        t++;
        
        if (t >= 60)
        {
            if (y < camera_get_view_y(view_get_camera(0)) || scrIRandomRange(0, 1) == 0)
            {
                t = 0;
                image_index = 2;
                hoverState++;
            }
            else
            {
                with (o24_Mas)
                    scrSfx(soundWingerAttack, 50);
                
                t = 0;
                image_index += 2;
                state = 40;
            }
        }
    }
    else if (hoverState == 2)
    {
        ysp += 0.2;
        yy += ysp;
        
        if (yy >= yLow)
        {
            if (ysp > 6)
            {
                with (o24_Mas)
                {
                    scrSfx(soundEnemyLandHard, 80);
                    tScreenShake = 10;
                }
            }
            
            yy = yLow;
            ysp = 0;
            image_index = 5;
            state = 30;
        }
    }
    
    y = floor(yy);
}
else if (state == 30)
{
    if (t++ >= 20)
    {
        t = scrChoose(20, 40);
        yBody = 24;
        image_index = 0;
        state = 10;
    }
}
else if (state == 40)
{
    t++;
    tAnim += (1 + (1.5 * abs(ysp)));
    
    if (tAnim >= 10)
    {
        tAnim = 0;
        
        if (image_index == 3)
            image_index = 4;
        else
            image_index = 3;
    }
    
    if (t <= 30)
        xsp += (0.25 * face);
    else
        xsp -= (0.25 * face);
    
    xx += xsp;
    
    if (face == 1)
        x = floor(xx);
    else
        x = ceil(xx);
    
    if (t < 20)
        ysp += 0.08;
    else
        ysp -= 0.08;
    
    yy += ysp;
    y = floor(yy);
    
    if (t >= 60)
    {
        t = 0;
        hoverState = 1;
        xsp = 0;
        image_index -= 2;
        state = 20;
    }
}

if (currRecoil < 3)
{
    if (life <= dmgRecoil[currRecoil])
    {
        if (state == 10)
        {
            currRecoil++;
            t = 0;
            
            if (instance_exists(o24_Player))
            {
                if (o24_Player.x < x)
                    face = -1;
                else
                    face = 1;
            }
            
            xsp = 0;
            ysp = 0;
            xAim = face * -96;
            tAnim = 0;
            image_index = 1;
            hoverState = 0;
            state = 20;
        }
    }
}

xx = clamp(xx, 7320, 7976);
x = clamp(x, 7320, 7976);
