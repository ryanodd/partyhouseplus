if (!active)
    exit;

if (state == 0)
{
    x += 32;
    xx = x;
    y -= 192;
    yy = y;
    state = 12;
}

if (state == 10)
{
    if (place_meeting(x + face, y, oBlockPar))
    {
        face *= -1;
        tJump = 0;
    }
    
    scrMovX(face * spd);
    
    if (tImg++ >= 5)
    {
        tImg = 0;
        image_index++;
        
        if (image_index >= 4)
            image_index = 0;
    }
    
    tJump += max(spd, 1);
    
    if (tJump >= 30)
    {
        tJump = 0;
        var pAir = false;
        var p = scr11_playerfind(x, y);
        
        if (p != -1)
        {
            if (p.state >= 1 && p.state <= 4)
                pAir = true;
        }
        
        if (scrIRandomRange(0, jRand) == 0 && !pAir)
        {
            scrSfx(sfx_kneel00, 40);
            jRand = 16;
            image_index = 4;
            state++;
        }
        else
        {
            jRand = max(jRand - 1, 0);
        }
    }
}
else if (state == 11)
{
    if (t++ >= 10)
    {
        scrSfx(sfx_jump04, 41);
        t = 0;
        image_index++;
        ysp = -2;
        state++;
    }
}
else if (state == 12)
{
    if (place_meeting(x + face, y, oBlockPar))
        face *= -1;
    
    scrMovX(face * spd);
    ysp += 0.03;
    var g = scrMovGrav(ysp);
    
    if (g != 0)
    {
        image_index = 0;
        state = 10;
    }
}

if (dHit)
{
    dHit = false;
    life--;
    pstate = state;
    pimg = image_index;
    image_index = 6;
    spd *= 1.25;
    dangerous = false;
    invincible = 3;
    state = 50;
}

if (state == 50)
{
    if ((tDamage % 3) == 0)
        xShake = scrChoose(-2, -1, -1, 0, 0, 0, 1, 1, 2);
    
    if (life > 0)
    {
        if (tDamage++ >= 75)
        {
            tDamage = 0;
            xShake = 0;
            image_index = pimg;
            dangerous = true;
            invincible = 2;
            state = pstate;
        }
    }
    else if (tDamage++ >= 150)
    {
        scrSfx(sfx_explosion06, 80);
        scrFX(s11_FxExpl, 0.5, x - 8, y - 16);
        scrFX(s11_FxExpl, 0.5, x + 8, y - 16);
        scrFX(s11_FxExpl, 0.5, x - 8, y);
        scrFX(s11_FxExpl, 0.5, x + 8, y);
        
        if (instance_exists(o11_Mas))
        {
            o11_Mas.endType = 0;
            o11_Mas.t = 0;
            o11_Mas.state = 150;
        }
        
        instance_destroy();
    }
}
