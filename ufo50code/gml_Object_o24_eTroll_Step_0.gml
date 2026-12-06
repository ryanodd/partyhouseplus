if (activeState == STATE_INACTIVE)
    exit;

if (activeState == STATE_FROZEN)
    exit;

if (!rankCheck)
{
    with (o24_Mas)
    {
        currZone = UnknownEnum.Value_7;
        scrBGM(zoneBgm[currZone]);
    }
    
    if (global.g24_deaths >= 4)
    {
        itemChance = 0;
        specialBonusItem = 1;
        sprite_index = s24_eTrollB;
        life = floor(life * 1.5);
        altVersion = true;
    }
    
    visible = true;
    rankCheck = true;
}

if (invincible == 2)
    invincible = 0;

if (state == 0)
{
    if (t++ >= 60)
    {
        t = 0;
        image_index++;
        xsp = -1;
        state = 1;
    }
}
else if (state == 1)
{
    if (t++ >= 10)
    {
        t = 0;
        image_index++;
        
        if (scrIRandomRange(0, 3) == 0)
        {
            bigJump = false;
            xsp = -0.75;
            ysp = -6;
        }
        else
        {
            with (o24_Mas)
            {
                mute(soundEnemyLandHard);
                scrSfx(soundTrollJump, 50);
            }
            
            bigJump = true;
            xsp = 1.4;
            ysp = -9;
            
            if (altVersion)
            {
                if (instance_number(o24_BigBomb) == 0)
                {
                    var _bomb = instance_create(x, y, o24_BigBomb);
                    _bomb.visible = true;
                }
            }
        }
        
        state = 2;
    }
}
else if (state == 2)
{
    xx += (face * xsp);
    xx = clamp(xx, camera_get_view_x(view_get_camera(0)) + 24, (camera_get_view_x(view_get_camera(0)) + 384) - 24);
    
    if (xsp < 0)
        x = ceil(xx);
    else
        x = floor(xx);
    
    ysp += 0.4;
    var test = scrMovGrav(ysp);
    
    if (test == 2)
    {
        if (bigJump)
        {
            with (o24_Mas)
            {
                scrSfx(soundEnemyLandHard, 80);
                tScreenShake = 10;
            }
        }
        
        if (instance_exists(oPlayer))
        {
            if (oPlayer.x < x)
                face = -1;
            else
                face = 1;
        }
        
        if (scrIRandomRange(0, 3) == 0)
        {
            image_index = 0;
            state = 0;
        }
        else
        {
            image_index = 1;
            state = 1;
        }
    }
}

enum UnknownEnum
{
    Value_7 = 7
}
