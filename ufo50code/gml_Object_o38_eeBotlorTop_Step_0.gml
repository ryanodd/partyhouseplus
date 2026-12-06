event_inherited();

if (!active)
    exit;

if (tt++ >= 60)
{
    tt = 0;
    
    if (instance_exists(oPlayer))
    {
        if (oPlayer.x < x)
            face = -1;
        else
            face = 1;
    }
}

if (mstate == 0)
{
    if (tm++ >= 5)
    {
        tm = 0;
        x += (4 * mdir);
        iLegs++;
        
        if (iLegs > 3)
            iLegs -= 3;
        
        if (((x - 8) % 16) == 0)
        {
            if (place_meeting(x + (16 * mdir), y + 32, oBlockPar) || !position_meeting(x + (32 * mdir), y + 56, oBlockPar))
                mdir *= -1;
            
            if (scrIRandomRange(0, 2) == 0)
            {
                iLegs = 0;
                tm = scrChoose(10, 20, 30, 60);
                mstate++;
            }
        }
    }
}
else if (mstate == 1)
{
    if (tm-- <= 0)
    {
        tm = 0;
        
        if (scrIRandomRange(0, 1) == 0)
            mdir *= -1;
        
        if (place_meeting(x + (16 * mdir), y + 32, oBlockPar) || !position_meeting(x + (32 * mdir), y + 56, oBlockPar))
            mdir *= -1;
        
        mstate = 0;
    }
}

if (ta-- <= 0)
{
    if (scrIRandomRange(0, r) != 0 || instance_number(o38_MissileB) > 4 || !scrOnScreenEx(192))
    {
        ta = scrChoose(10, 30, 60);
        
        if (r > 0)
            r--;
        
        if (aim == 0)
            aim = 1;
        else if (aim == 4)
            aim = 3;
        else
            aim += scrChoose(-1, 1);
        
        image_index = aim;
    }
    else
    {
        with (o38_Mas)
            scrSfx(soundBotlorShoot, 50, false, false);
        
        r = 8;
        var bdir = (90 - (90 * face)) + (22.5 * (aim - 2) * face);
        var xb = round(x + lengthdir_x(16, bdir) + (8 * face));
        var yb = round(y + lengthdir_y(16, bdir));
        var b = instance_create(xb, yb, o38_MissileB);
        b.speed = 2.5;
        b.direction = bdir;
        b.image_index = (bdir % 90) / 22.5;
        ta = 60;
    }
}

if (verify(legs))
{
    legs.x = x;
    legs.face = mdir;
    legs.image_index = iLegs;
}
