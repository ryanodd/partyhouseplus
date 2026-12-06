if (y > (camera_get_view_y(view_get_camera(0)) + 216 + 16) && vspeed > 0)
    y = camera_get_view_y(view_get_camera(0)) - 16;

if (y < (camera_get_view_y(view_get_camera(0)) - 16) && vspeed < 0)
    y = camera_get_view_y(view_get_camera(0)) + 216 + 16;

if ((vspeed == vspeedMax && hspeed == 0) || (speed == 0 && y < (camera_get_view_y(view_get_camera(0)) + 32)))
{
    resetTimer++;
    
    if (resetTimer >= resetTimerMax)
    {
        with (o26__Game)
            scrSfx(soundBallReset, 50);
        
        speed = 0;
        instance_create(x, y, oFX_CloudPuff);
        x = origX;
        y = origY;
        instance_create(x, y, oFX_CloudPuff);
        resetTimer = 0;
    }
}
else
{
    resetTimer = 0;
}

if (speed < 4)
{
    charged = 0;
    sprite_index = s26_SoccerBall;
    alarm[0] = -1;
}

if (player != -4)
{
    visible = false;
    
    if (player.faceLeft)
    {
        if (!faceLeft)
        {
            if (x > (player.x - 8))
            {
                hspeed = -4;
            }
            else
            {
                hspeed = 0;
                faceLeft = true;
            }
        }
        else
        {
            faceLeft = true;
            x = player.x - 8;
        }
    }
    else if (faceLeft)
    {
        if (x < (player.x + 8))
        {
            hspeed = 4;
        }
        else
        {
            hspeed = 0;
            faceLeft = false;
        }
    }
    else
    {
        faceLeft = false;
        x = player.x + 8;
    }
    
    y = player.y + 8;
}
else
{
    if (!on_ground)
    {
        comboMeter = 30;
        
        if (vspeed < vspeedMax)
            vspeed += 0.2;
        else
            vspeed = vspeedMax;
        
        hspeed = approach(hspeed, 0, 0.05);
        
        if (speed >= 4)
        {
            if (hspeed < 0)
                sprite_index = s26_SoccerBallSpinL;
            else
                sprite_index = s26_SoccerBallSpinR;
        }
    }
    else
    {
        hspeed = approach(hspeed, 0, 0.2);
        vspeed = 0;
        
        if (!instance_place(x, y + 8, o26_Plat) && !instance_place(x, y + 8, o26__Wall))
            on_ground = false;
        
        if (comboMeter > 0)
            comboMeter -= 1;
        else
            combo = 0;
    }
    
    if (vspeed > 0)
    {
        obj = instance_place(x, y + vspeed, o26__Wall);
        
        if (verify(obj))
        {
            y = obj.y - 8;
            
            if (vspeed < 2)
            {
                vspeed = 0;
                on_ground = true;
            }
            else
            {
                vspeed = -vspeed * 0.5;
            }
        }
        
        obj = instance_place(x, y + vspeed, obj_jumpthru);
        
        if (obj && y < (obj.y - 4))
        {
            y = obj.y - 8;
            
            if (vspeed < 2)
            {
                vspeed = 0;
                on_ground = true;
            }
            else
            {
                vspeed = -vspeed * 0.5;
            }
        }
    }
}

if (sprite_index == s26_SoccerBall && comboMeter == 0 && combo == 0)
    sprite_index = s26_SoccerBallDead;
