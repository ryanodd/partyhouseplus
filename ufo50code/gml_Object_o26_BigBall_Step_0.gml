if (player == 0 && !verify(o26_Player1))
    exit;

if (player != 0 && !verify(o26_Player2))
    exit;

var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));

if (state == 1)
{
    if (player == 0)
    {
        o26_Player1.x = x;
        o26_Player1.y = y;
    }
    else
    {
        o26_Player2.x = x;
        o26_Player2.y = y;
    }
    
    if (vspeed < 8)
        vspeed += 0.25;
    
    var moveSpeed = 1.2;
    
    if (x > (_xview + endX))
    {
        if (abs(x - (_xview + endX)) < moveSpeed)
            x -= abs(x - (_xview + endX));
        else
            x -= moveSpeed;
    }
    else if (x < (_xview + endX))
    {
        if (abs((_xview + endX) - x) < moveSpeed)
            x += abs((_xview + endX) - x);
        else
            x += moveSpeed;
    }
    
    if ((y + vspeed) > (_yview + 192))
    {
        if (abs(x - (_xview + endX)) < 1 && (o26__Game.state == -1 || o26__Game.state == 0))
        {
            y = _yview + 192;
            speed = 0;
            o26__Game.bigBallReady += 1;
            state = 11;
        }
        else
        {
            if (visible)
            {
                with (o26__Game)
                    scrSfx(o26__Game.soundBigBallBounce, 50, false, false);
            }
            
            y = _yview + 192;
            vspeed = -8;
        }
    }
}
else if (state == 11)
{
    if (o26__Game.numPlayers == 1 || o26__Game.bigBallReady == 2)
    {
        with (o26__Game)
        {
            if (stateBGM < 2)
            {
                if (level < 8)
                    scrBGM(bgm26_gameplay);
                else
                    scrBGM(bgm26_boss);
                
                stateBGM = 2;
            }
        }
        
        if (o26__Game.world == 0 && o26__Game.level == 0)
            scrResetSpeedRun();
        
        if (player == 0)
        {
            with (o26_Player1)
                state = 0;
            
            o26_Player1.visible = visible;
        }
        else
        {
            with (o26_Player2)
            {
                if (o26__Game.numPlayers == 2)
                    player = 1;
                
                faceLeft = true;
                state = 0;
            }
            
            o26_Player2.visible = visible;
        }
        
        obj = instance_create(x, y, o26_BigBallTop);
        obj.vspeed = -4;
        obj.visible = visible;
        obj = instance_create(x, y, o26_BigBallBottom);
        obj.vspeed = 4;
        obj.visible = visible;
        o26__Game.state = 0;
        
        with (o26_Timer)
        {
            if (x < (_xview + 384) && y < (_yview + 216))
                alarm[0] = interval;
        }
        
        instance_destroy();
    }
}
else if (state == 2)
{
    x = floor(x);
    y = floor(y);
    
    if (player == 0)
    {
        o26_Player1.x = x;
        o26_Player1.y = y;
    }
    else
    {
        o26_Player2.x = x;
        o26_Player2.y = y;
    }
    
    if (vspeed < 8)
        vspeed += 0.25;
    
    if (x > (_xview + 192))
        x--;
    else if (x < (_xview + 192))
        x++;
    
    if (x == (_xview + 192))
    {
        if (y >= (_yview + 64) && y < (_yview + 64 + 16))
        {
            state = 3;
            vspeed = 0;
            
            with (o26_BigBall)
            {
                tx = x - _xview;
                ty = y - _yview;
            }
            
            with (o26__Game)
            {
                if (stateBGM == 0)
                {
                    scrBGM(bgm26_stingStart, false);
                    stateBGM = 1;
                }
                
                state = -1;
                world += 1;
                level = 0;
                jumpLevels = 1;
                endWorld = false;
                debugOn = false;
                set_view(0, 448 * world);
                _xview = camera_get_view_x(view_get_camera(0));
                _yview = camera_get_view_y(view_get_camera(0));
                scrActivateRegion(0, (448 * world) - 96, 384, 408, true);
            }
            
            x = _xview + 192;
            y = floor(_yview + ty);
            endX = 32;
            
            if (player == 1)
                endX = 352;
            
            alarm[0] = 60;
            
            with (o26_BigBall)
            {
                if (state != 3)
                {
                    with (o26_BigBall)
                        alarm[0] = -1;
                    
                    state = 21;
                    x = floor(_xview + tx);
                    y = floor(_yview + ty);
                }
            }
        }
    }
    
    if ((y + vspeed) > (_yview + 192))
    {
        if (visible)
        {
            with (o26__Game)
                scrSfx(o26__Game.soundBigBallBounce, 50, false, false);
        }
        
        y = _yview + 192;
        vspeed = -8;
    }
}
else if (state == 21)
{
    if (player == 0)
    {
        o26_Player1.x = x;
        o26_Player1.y = y;
    }
    else
    {
        o26_Player2.x = x;
        o26_Player2.y = y;
    }
    
    if (vspeed < 8)
        vspeed += 0.25;
    
    if (x > (_xview + 192))
        x -= 1;
    else if (x < (_xview + 192))
        x += 1;
    
    if (x == (_xview + 192))
    {
        if (y > (_yview + 64) && y < (_yview + 64 + 16))
        {
            state = 3;
            endX = 32;
            
            if (player == 1)
                endX = 352;
            
            with (o26_BigBall)
                alarm[0] = 60;
        }
    }
    
    if ((y + vspeed) > (_yview + 192))
    {
        if (visible)
        {
            with (o26__Game)
                scrSfx(o26__Game.soundBigBallBounce, 50, false, false);
        }
        
        y = _yview + 192;
        vspeed = -8;
    }
}
else if (state == 3)
{
    vspeed = 0;
    
    if (y < (_yview + 64))
    {
        y += 1;
        
        if (y > (_yview + 64))
            y = _yview + 64;
    }
    else if (y > (_yview + 64))
    {
        y -= 1;
        
        if (y < (_yview + 64))
            y = _yview + 64;
    }
    else
    {
        y = _yview + 64;
        state = 0;
    }
}
