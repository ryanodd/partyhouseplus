with (o22_Game)
{
    if (state == STATE_CHAR_SELECT || state == STATE_VICTORY)
        other.visible = false;
    else
        other.visible = true;
}

origX = camera_get_view_x(view_get_camera(0)) + 192;
origY = camera_get_view_y(view_get_camera(0)) + 216;

if (state == STATE_INACTIVE)
{
    visible = false;
    x = origX;
    y = origY;
    penaltyTimer = 0;
    penaltySide = NONE;
}
else if (state == STATE_WATCH_RALLY)
{
    visible = true;
    
    if (penaltyTimer)
    {
        penaltyTimer--;
        
        if (lookDirection == LT)
            sprite_index = s22_RefScoreL;
        else if (lookDirection == RT)
            sprite_index = s22_RefScoreR;
        else
            sprite_index = s22_Ref;
    }
    else if (instance_exists(o22_Ball))
    {
        if (o22_Ball.x < (x - 64))
            sprite_index = s22_RefLookL;
        else if (o22_Ball.x > (x + 64))
            sprite_index = s22_RefLookR;
        else
            sprite_index = s22_Ref;
    }
}
else if (state == STATE_TOSS_BALL)
{
    visible = true;
    
    if (substate == 0)
    {
        x = origX;
        y = origY;
        penaltyTimer = 0;
        penaltySide = NONE;
        direction = 90;
        speed = 1;
        sprite_index = s22_Ref;
        scr22_SwitchSub(1);
    }
    else if (substate == 1)
    {
        if (y <= (origY - 24))
        {
            speed = 0;
            scr22_SwitchSub(2);
        }
    }
    else if (substate == 2)
    {
        if (miscCount++ >= 24)
            scr22_SwitchSub(3);
    }
    else if (substate == 3)
    {
        scrSfx(sfx_switch01, 10);
        
        if (lookDirection == LT)
        {
            sprite_index = s22_RefThrowL;
            
            with (o22_Ball)
            {
                x = other.x;
                direction = 140 + scrIRandomRange(-5, 5);
                speed = max(1.8 * global.g22_speed, 1.4400000000000002);
                scr22_SwitchState(STATE_ACTIVE);
                hitDir = -1;
            }
        }
        else
        {
            sprite_index = s22_RefThrowR;
            
            with (o22_Ball)
            {
                y = other.y;
                direction = 40 + scrIRandomRange(-5, 5);
                speed = max(1.8 * global.g22_speed, 1.4400000000000002);
                scr22_SwitchState(STATE_ACTIVE);
                hitDir = 1;
            }
        }
        
        scr22_AIReact();
        scr22_SwitchSub(4);
    }
    else if (substate == 4)
    {
        if (miscCount++ >= 24)
        {
            sprite_index = s22_Ref;
            scr22_SwitchSub(5);
        }
    }
    else if (substate == 5)
    {
        direction = 270;
        speed = 1;
        
        if (y >= origY)
        {
            y = origY;
            scr22_SwitchState(STATE_WATCH_RALLY);
            speed = 0;
        }
    }
}
else if (state == STATE_AWARD_POINT)
{
    visible = true;
    
    if (lookDirection == LT)
        sprite_index = s22_RefScoreL;
    else if (lookDirection == RT)
        sprite_index = s22_RefScoreR;
    else
        sprite_index = s22_Ref;
}
