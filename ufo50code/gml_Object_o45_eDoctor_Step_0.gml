if (instance_exists(oTextBox) || o45__Game.state == -99)
{
    speed = 0;
    hspd = 0;
    exit;
}

with (o45__pAsimov)
{
    if (aes_dialog <= 3)
    {
        aes_dialog = 4;
        aes_intro = 0;
    }
    
    if (aes_intro < 100)
        exit;
}

event_inherited();

if (x < camera_get_view_x(view_get_camera(0)) || x > (camera_get_view_x(view_get_camera(0)) + 384) || y < camera_get_view_y(view_get_camera(0)) || y > (camera_get_view_y(view_get_camera(0)) + 216))
    exit;

if (on_ground)
{
    var accel = S_RUN_ACCEL;
    var fric = S_RUN_FRIC;
}
else
{
    var accel = S_AIR_ACCEL;
    var fric = S_AIR_FRIC;
}

with (o45__pAsimov)
{
    if (state == -99)
        hp = 1;
}

if (stunned || hp <= 0)
{
    if (on_ground)
    {
        animState = ANIM_HURT;
        
        if (vspd >= 1)
        {
            on_ground = false;
            vspd = -vspd * 0.8;
            hspd = hspd / 2;
            moveCount = 50;
        }
        else
        {
            vspd = 0;
            hspd = approach(hspd, 0, 0.5);
            
            if (hp > 0)
            {
                if (moveCount > 0)
                    moveCount -= 1;
                else
                    stunned = false;
            }
            else
            {
                with (oFX_Delay)
                    instance_destroy();
                
                if (!dead)
                {
                    dead = true;
                    blink = 999;
                    alarm[10] = 120;
                    alarm[11] = 1;
                }
            }
        }
        
        exit;
    }
    else
    {
        if (alarm[9] > 0)
            alarm[9] = 10;
        
        vspd = approach(vspd, S_MAX_V, S_GRAVITY);
        animState = ANIM_HURT;
        state = 0;
        exit;
    }
}

if (!instance_exists(o45__pAsimov))
{
    hspd = 0;
}
else if (state == -1)
{
    if (moveCount > 0)
        moveCount -= 1;
    else
        state = 0;
}
else if (state == 0)
{
    hspd = 0;
    animState = ANIM_IDLE;
    
    if (instance_exists(o45__pAsimov))
    {
        if (o45__pAsimov.x < x)
            faceLeft = true;
        else
            faceLeft = false;
    }
    
    if (moveCount-- <= 0)
    {
        state = scrChoose(1, 2);
        moveCount = 60;
        
        if (state == 2)
        {
            with (o45__Game)
                scrSfx(soundDilloJump, 40, false, false);
        }
    }
    
    vspd = approach(vspd, S_MAX_V, S_GRAVITY);
}
else if (state == 1)
{
    vspd = approach(vspd, S_MAX_V, S_GRAVITY);
    
    if (moveCount < 40)
    {
        animState = ANIM_DASH + ((x div 16) % 2);
        
        if (faceLeft)
            hspd = -4;
        else
            hspd = 4;
    }
    else
    {
        animState = ANIM_WALK + ((x div 8) % 2);
        
        if (faceLeft)
            hspd = 1;
        else
            hspd = -1;
    }
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        hspd = 0;
        state = 11;
        moveCount = 20;
    }
}
else if (state == 11)
{
    vspd = approach(vspd, S_MAX_V, S_GRAVITY);
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        state = 0;
        moveCount = hp * 3;
    }
}
else if (state == 2)
{
    animState = ANIM_SPIN;
    vspd = -4;
    
    if (place_meeting(x, y - 1, obj_floor))
    {
        vspd = 0;
        hspd = clamp(hspd + (sign(o45__pAsimov.x - x) * 0.5), -4, 4);
        
        if (abs(o45__pAsimov.x - x) < 12)
        {
            hspd = 0;
            state = 21;
            moveCount = 30;
        }
    }
}
else if (state == 21)
{
    animState = ANIM_SPIN;
    hspd = 0;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        vspd = S_MAX_V;
        state = 22;
        moveCount = 60;
    }
}
else if (state == 22)
{
    animState = ANIM_SPIN;
    
    if (on_ground)
    {
        with (o45__Game)
            scrSfx(soundDilloSlam, 50);
        
        var _p1 = scrChoose(1, 2, 3);
        var _p2 = scrChoose(1, 2, 3);
        
        for (var _i = 0; _i < 4; _i++)
        {
            var _k = -1;
            
            repeat (2)
            {
                with (instance_create(x, y + 16, oFX_Delay))
                {
                    if ((_i == _p1 && _k == -1) || (_i == _p2 && _k == 1))
                    {
                        createObj = o45_eGrenade;
                        createSpr = s45_eFlask;
                    }
                    else
                    {
                        createObj = o45_eFire;
                        createSpr = s45_eFireball;
                    }
                    
                    createSpd = (5 - _i) + ((1 - (other.hp / 30)) * 2);
                    createDir = 90 + (20 * _k * _i);
                    alarm[0] = (_i * 5) + 1;
                    createAni = 0.2;
                }
                
                _k = 1;
            }
        }
        
        state = 23;
        moveCount = 20;
    }
    else
    {
        vspd = 5;
    }
}
else if (state == 23)
{
    animState = ANIM_LAND;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        state = 0;
        moveCount = hp * 3;
    }
}
