var fric, accel;

if (on_ground)
{
    accel = S_RUN_ACCEL;
    fric = S_RUN_FRIC;
    max_hspd = S_MAX_H;
}
else
{
    accel = S_AIR_ACCEL;
    fric = S_AIR_FRIC;
    max_hspd = S_MAX_H_AIR;
}

scrGetInput(0);

if (holdRight)
{
    if (hspd < 0)
        hspd = approach(hspd, 0, fric);
    
    hspd = approach(hspd, max_hspd, accel);
    
    if (hspd > 0)
    {
    }
    
    if (on_ground)
        faceLeft = false;
}
else if (holdLeft)
{
    if (hspd > 0)
        hspd = approach(hspd, 0, fric);
    
    hspd = approach(hspd, -max_hspd, accel);
    
    if (hspd < 0)
    {
    }
    
    if (on_ground)
        faceLeft = true;
}
else
{
    hspd = approach(hspd, 0, fric);
    crouching = false;
}

if (holdUp)
{
}
else if (holdDown)
{
    if (on_ground)
    {
        crouching = true;
        hspd = 0;
    }
    else
    {
    }
}
else
{
}

if (on_ground)
{
    if (state == STATE_JUMP || state == STATE_JUMPF)
        state = 0;
    
    candj = true;
    
    if (fire2pressed)
    {
        if (holdLeft || holdRight)
        {
            vspd = S_JUMPF_SPEED;
            hspd *= JUMPF_HBOOST;
            state = STATE_JUMPF;
        }
        else
        {
            vspd = S_JUMP_SPEED;
            state = STATE_JUMP;
        }
    }
}
else
{
    vspd = approach(vspd, S_MAX_V, S_GRAVITY);
}

if (fire1pressed)
{
    if (holdUp)
    {
    }
    else if (holdDown && !on_ground)
    {
    }
    else
    {
    }
}

if (comboCount > 0)
    comboCount -= 1;
else
    combo = 0;
