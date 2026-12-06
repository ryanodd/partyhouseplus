if (instance_exists(oTextBox) || o45__Game.state == -99)
{
    speed = 0;
    hspd = 0;
    exit;
}

with (o45__pAsimov)
{
    if (aes_dialog <= 0)
    {
        aes_dialog = 1;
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
    {
        hp = 1;
        exit;
    }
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
                {
                    moveCount -= 1;
                }
                else
                {
                    with (o45__Game)
                        scrSfx(soundPyratJump, 40, false, false);
                    
                    stunned = false;
                    animState = ANIM_JUMP;
                    vspd = -7;
                    
                    if (rand(1, 2) == 1)
                    {
                        if (faceLeft)
                            hspd = -2;
                        else
                            hspd = 2;
                        
                        moveCount = 40;
                        state = 2;
                    }
                    else
                    {
                        if (faceLeft)
                            hspd = -3;
                        else
                            hspd = 3;
                        
                        moveCount = 20;
                        state = 0;
                    }
                    
                    var obj = instance_create(x - 8, y, o45_eFire);
                    obj.direction = 135;
                    obj = instance_create(x + 8, y, o45_eFire);
                    obj.direction = 45;
                }
            }
            else if (!dead)
            {
                dead = true;
                blink = 999;
                alarm[10] = 120;
                alarm[11] = 1;
            }
        }
        
        exit;
    }
    else if (state == 0 || state == 1)
    {
        if (alarm[9] > 0)
            alarm[9] = 10;
        
        vspd = approach(vspd, S_MAX_V, S_GRAVITY);
        animState = ANIM_HURT;
        exit;
    }
}

if (on_ground)
{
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
        
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            var n = rand(1, 4);
            
            if (n == 1)
            {
                animState = ANIM_SHOOT;
                state = 1;
                moveCount = 40;
            }
            else if (n == 2)
            {
                animState = ANIM_SHOOTHIGH;
                state = 1;
                moveCount = 40;
            }
            else if (n == 3)
            {
                with (o45__Game)
                    scrSfx(soundPyratJump, 40, false, false);
                
                animState = ANIM_JUMP;
                vspd = -7;
                
                if (faceLeft)
                    hspd = -3;
                else
                    hspd = 3;
                
                moveCount = 20;
            }
            else if (n == 4)
            {
                with (o45__Game)
                    scrSfx(soundPyratJump, 40, false, false);
                
                animState = ANIM_JUMP;
                vspd = -7;
                
                if (faceLeft)
                    hspd = -2;
                else
                    hspd = 2;
                
                state = 2;
                moveCount = 40;
            }
        }
    }
    else if (state == 1)
    {
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else if (animState == ANIM_SHOOTHIGH)
        {
            with (o45__Game)
                scrSfx(soundPyratShot, 50);
            
            var obj;
            
            if (faceLeft)
            {
                obj = instance_create(x - 8, y - 16, o45_eFireball);
                obj.direction = 135;
            }
            else
            {
                obj = instance_create(x + 8, y - 16, o45_eFireball);
                obj.direction = 45;
            }
            
            obj.speed = 3;
            state = 11;
            moveCount = 20;
        }
        else
        {
            with (o45__Game)
                scrSfx(soundPyratShot, 50);
            
            var obj;
            
            if (faceLeft)
            {
                obj = instance_create(x - 16, y - 4, o45_eFireball);
                obj.direction = 180;
            }
            else
            {
                obj = instance_create(x + 16, y - 4, o45_eFireball);
                obj.direction = 0;
            }
            
            obj.speed = 3;
            state = 11;
            moveCount = 20;
        }
    }
    else if (state == 11)
    {
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            state = 0;
            reloadCount = reloadCountMax;
        }
    }
}
else if (state == 2)
{
    if (vspd >= 0 && y > (origY - 112))
    {
        animState = ANIM_HANG;
        
        if (moveCount > 30)
            faceLeft = o45__pAsimov.x < x;
        
        vspd = 0;
        hspd = 0;
        
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            with (o45__Game)
                scrSfx(soundPyratShot, 50);
            
            if (faceLeft)
            {
                if (scrChoose(0, 1))
                {
                    var obj = instance_create(x - 16, y + 16, o45_eFireball);
                    obj.direction = 225;
                    obj.speed = 3;
                }
                else
                {
                    var obj = instance_create(x - 16, y + 16, o45_eFireball);
                    obj.direction = 247;
                    obj.speed = 1.5;
                    obj = instance_create(x - 16, y + 16, o45_eFireball);
                    obj.direction = 203;
                    obj.speed = 1.5;
                }
            }
            else if (scrChoose(0, 1))
            {
                var obj = instance_create(x + 16, y + 16, o45_eFireball);
                obj.direction = 315;
                obj.speed = 3;
            }
            else
            {
                var obj = instance_create(x + 16, y + 16, o45_eFireball);
                obj.direction = 337;
                obj.speed = 1.5;
                obj = instance_create(x + 16, y + 16, o45_eFireball);
                obj.direction = 293;
                obj.speed = 1.5;
            }
            
            state = 21;
            moveCount = 60;
        }
    }
    else
    {
        vspd = approach(vspd, S_MAX_V, S_GRAVITY);
    }
}
else if (state == 21)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        animState = ANIM_JUMP;
        vspd = -2;
        
        if (faceLeft)
            hspd = -2;
        else
            hspd = 2;
        
        state = 0;
    }
}
else
{
    vspd = approach(vspd, S_MAX_V, S_GRAVITY);
}

if (animState == ANIM_HANG || animState == ANIM_SHOOT || animState == ANIM_SHOOTHIGH)
    hspd = 0;

if (thrownCount > 0)
    thrownCount -= 1;

if (reloadCount > 0)
    reloadCount -= 1;
