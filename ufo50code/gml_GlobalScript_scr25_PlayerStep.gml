function scr25_PlayerStep()
{
    if (blink > 0)
    {
        blink -= 1;
    }
    else
    {
        blinkToggle = false;
        alarm[11] = -1;
    }
    
    if (frameSkip)
    {
        frameSkip = false;
        exit;
    }
    
    if (menuDelay > 0)
        menuDelay -= 1;
    
    if (!visible)
        exit;
    
    if (stunCount > 0)
    {
        stunCount -= 1;
        exit;
    }
    
    if (verify(oTextBox) || verify(oConfirm))
        exit;
    
    if (o25__Game.substate == -1 || o25__Game.substate == 100)
        exit;
    
    xVel = 0;
    yVel = 0;
    
    if (!menuOn)
    {
        scrGetInput(type);
        
        if (holdUp && holdRight)
        {
            faceLeft = false;
            direction = 45;
            dir = 1;
            xVel = walkSpeed * sqrt(0.5);
            yVel = -walkSpeed * sqrt(0.5);
        }
        else if (holdUp && holdLeft)
        {
            faceLeft = true;
            direction = 135;
            dir = 1;
            xVel = -walkSpeed * sqrt(0.5);
            yVel = -walkSpeed * sqrt(0.5);
        }
        else if (holdDown && holdLeft)
        {
            faceLeft = true;
            direction = 225;
            dir = 3;
            xVel = -walkSpeed * sqrt(0.5);
            yVel = walkSpeed * sqrt(0.5);
        }
        else if (holdDown && holdRight)
        {
            faceLeft = false;
            direction = 315;
            dir = 3;
            xVel = walkSpeed * sqrt(0.5);
            yVel = walkSpeed * sqrt(0.5);
        }
        else if (holdUp)
        {
            faceLeft = false;
            direction = 90;
            dir = 0;
            yVel -= walkSpeed;
        }
        else if (holdLeft)
        {
            faceLeft = true;
            direction = 180;
            dir = 2;
            xVel -= walkSpeed;
        }
        else if (holdDown)
        {
            faceLeft = false;
            direction = 270;
            dir = 4;
            yVel += walkSpeed;
        }
        else if (holdRight)
        {
            faceLeft = false;
            direction = 0;
            dir = 2;
            xVel += walkSpeed;
        }
    }
    
    if (collision_rectangle((x - 8) + xVel, y, x + 7 + xVel, y + 7, obj_floor, 0, 1))
        xVel = 0;
    
    if (collision_rectangle(x - 8, y + yVel, x + 7, y + 7 + yVel, obj_floor, 0, 1))
        yVel = 0;
    
    x += xVel;
    y += yVel;
    
    if (fire1)
    {
        scrSfx(sfx_shot04, 30);
        scr25_AcidShot();
        
        with (o25_Ant)
        {
            if (type == other.type && class == 1 && command == 3)
            {
                direction = point_direction(x, y, other.x + (dcos(other.direction) * 48), other.y - (dsin(other.direction) * 48));
                scr25_SetAnimationDir();
                scr25_AcidShot();
            }
        }
    }
    
    if (menuOn)
    {
        scrGetInput(type);
        var pSel = sel;
        
        if (pressUp)
        {
            if (sel == MENU_MAKE_WORKERS)
                sel = MENU_MAKE_SOLDIERS;
            else if (sel == MENU_MAKE_SOLDIERS)
                sel = MENU_SURRENDER;
            else
                sel = MENU_MAKE_WORKERS;
        }
        else if (pressLeft)
        {
            if (sel == MENU_HOLD)
                sel = MENU_SOLDIER_HOLD;
            else
                sel = MENU_HOLD;
        }
        else if (pressRight)
        {
            if (sel == MENU_FOLLOW)
                sel = MENU_SOLDIER_FOLLOW;
            else
                sel = MENU_FOLLOW;
        }
        else if (pressDown)
        {
            if (sel == MENU_INSTINCT)
                sel = MENU_SOLDIER_INSTINCT;
            else
                sel = MENU_INSTINCT;
        }
        
        if (pSel != sel)
            scrSfx(sfx_navi04, 61);
        
        if (fire2released)
        {
            if (sel == MENU_SURRENDER)
            {
                with (o25__Game)
                {
                    activate = true;
                    state = 10;
                    surrenderingPlayer = other.type + 1;
                }
            }
            else if (sel == MENU_HOLD || sel == MENU_FOLLOW || sel == MENU_INSTINCT || sel == MENU_SOLDIER_HOLD || sel == MENU_SOLDIER_FOLLOW || sel == MENU_SOLDIER_INSTINCT)
            {
                scrSfx(sfx_select04, 65);
                var orders;
                
                if (sel == MENU_HOLD || sel == MENU_SOLDIER_HOLD)
                    orders = 2;
                else if (sel == MENU_FOLLOW || sel == MENU_SOLDIER_FOLLOW)
                    orders = 3;
                else if (sel == MENU_INSTINCT || sel == MENU_SOLDIER_INSTINCT)
                    orders = 0;
                
                var soldiersOnly;
                
                if (sel == MENU_SOLDIER_HOLD || sel == MENU_SOLDIER_FOLLOW || sel == MENU_SOLDIER_INSTINCT)
                    soldiersOnly = true;
                else
                    soldiersOnly = false;
                
                with (o25_Ant)
                {
                    if (type == other.type && (!soldiersOnly || class == 1) && scrDistanceToObject(other.id) < 48)
                    {
                        obj = instance_create(x, y - 16, o25_Alert);
                        obj.target = id;
                        state = ANTSTATE_IDLE;
                        command = orders;
                    }
                }
            }
            else if (sel == MENU_MAKE_WORKERS || sel == MENU_MAKE_SOLDIERS)
            {
                scrSfx(sfx_select04, 65);
                
                if (sel == MENU_MAKE_SOLDIERS)
                    makeSoldiers = true;
                else
                    makeSoldiers = false;
                
                with (o25__AntQueen)
                {
                    if (type == other.type)
                    {
                        obj = instance_create(x, y - 24, o25_Alert);
                        obj.target = id;
                        makeSoldiers = other.makeSoldiers;
                    }
                }
            }
        }
    }
    
    if (fire2 && o25__Game.substate == 0 && menuDelay == 0)
    {
        if (!menuOn)
            scrSfx(sfx_navi03, 60);
        
        menuOn = true;
    }
    else
    {
        menuOn = false;
        sel = 0;
    }
}
