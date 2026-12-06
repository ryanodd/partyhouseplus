with (o22_HandLeft)
    instance_destroy();

with (o22_HandRight)
    instance_destroy();

with (o22_CharselLeft)
    instance_destroy();

with (o22_PortraitLeft)
    instance_destroy();

with (o22_CharselRight)
    instance_destroy();

with (o22_PortraitRight)
    instance_destroy();

if (substate == 0)
{
    var _selPrev = sel;
    
    if (pressUp)
        sel--;
    else if (pressDown)
        sel++;
    
    sel = scrWrap(sel, 5);
    
    if (sel != _selPrev)
        scrSfx(sfx_navi06, 40);
    
    if (pressLeft ^^ pressRight ^^ fire2pressed)
    {
        switch (sel)
        {
            case 0:
                var _goalPrev = global.g22_scoreGoal;
                
                if (pressRight)
                    global.g22_scoreGoal++;
                else if (pressLeft)
                    global.g22_scoreGoal--;
                
                global.g22_scoreGoal = clamp(global.g22_scoreGoal, 4, 20);
                
                if (global.g22_scoreGoal != _goalPrev)
                    scrSfx(sfx_switch02, 50);
                
                break;
            
            case 1:
                var _activePrev = global.g22_timeActive;
                var _limitPrev = global.g22_timeLimit;
                
                if (pressRight)
                {
                    if (!global.g22_timeActive)
                        global.g22_timeActive = true;
                    else
                        global.g22_timeLimit++;
                }
                else if (pressLeft)
                {
                    if (global.g22_timeLimit <= 1)
                        global.g22_timeActive = false;
                    else if (global.g22_timeActive)
                        global.g22_timeLimit--;
                    else
                        global.g22_timeActive = true;
                }
                else if (fire2pressed)
                {
                    global.g22_timeActive = !global.g22_timeActive;
                }
                
                global.g22_timeLimit = clamp(global.g22_timeLimit, 1, 10);
                
                if (_activePrev != global.g22_timeActive || _limitPrev != global.g22_timeLimit)
                    scrSfx(sfx_switch02, 50);
                
                break;
            
            case 2:
                scrSfx(sfx_switch02, 50);
                global.g22_enforceRules = !global.g22_enforceRules;
                break;
            
            case 3:
                scrSfx(sfx_switch02, 50);
                
                if (pressRight || fire2pressed)
                {
                    global.g22_speed += 0.2;
                    
                    if (global.g22_speed > 1.2)
                        global.g22_speed = 0.8;
                }
                else if (pressLeft)
                {
                    global.g22_speed -= 0.2;
                    
                    if (global.g22_speed < 0.8)
                        global.g22_speed = 1.2;
                }
                
                break;
            
            case 4:
                if (fire2pressed)
                {
                    scrSfx(sfx_select09, 50);
                    scrSaveGame(2);
                    scr22_SwitchSub(1);
                }
                
                break;
        }
    }
}
else if (substate == 1)
{
    if (miscCount++ > 50)
        scrExitToTitleScreen();
}
