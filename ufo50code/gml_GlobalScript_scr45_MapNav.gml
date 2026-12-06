function scr45_MapNav()
{
    if (miscCount > 0)
    {
        if (!instance_exists(oTextBox))
            miscCount -= 1;
    }
    else
    {
        if (instance_exists(oTextBox))
            exit;
        
        scene = 0;
        
        if (modeTransition != 0)
            exit;
        
        scrGetInput(0);
        var _navi_delta = 0;
        
        if (pressLeft)
            _navi_delta = -1;
        else if (pressRight)
            _navi_delta = 1;
        
        if (_navi_delta != 0)
        {
            scrSfx(soundMapNavi, 50);
            sel += _navi_delta;
            sel = scrWrap(sel, 4);
            
            if ((sel == 0 && missionStatus.get_done("octavio")) || (sel == 1 && missionStatus.get_done("engle")) || (sel == 2 && missionStatus.get_done("guin")) || (sel == 3 && missionStatus.get_done("huxley")))
            {
                with (o45_MapNode)
                {
                    if (num != other.sel)
                        continue;
                    
                    y -= 2;
                    
                    with (instance_create(x, y, o45_Alert))
                    {
                        depth = other.depth - 1;
                        vspeed *= 0.8;
                        alarm[0] = 20;
                    }
                }
            }
            
            with (o45_MapNode)
            {
                if (num == other.sel)
                    active = true;
                else
                    active = false;
            }
            
            with (o45_mapAsimoff)
            {
                visible = true;
                image_index = 0;
            }
            
            with (o45_mapEngle)
            {
                visible = true;
                image_index = 0;
            }
            
            with (o45_mapGuin)
            {
                visible = true;
                image_index = 0;
            }
            
            with (o45_mapHuxley)
            {
                visible = true;
                image_index = 0;
            }
        }
        else if (fire2pressed)
        {
            var _prevSubstate = substate;
            
            if (sel == 0)
            {
                if (missionStatus.octavio.captured)
                    substate = GAMESUBST_GO_TO_RESCUE;
                else if (!missionStatus.octavio.won)
                    substate = 1100;
            }
            else if (sel == 1)
            {
                if (missionStatus.engle.captured)
                    substate = GAMESUBST_GO_TO_RESCUE;
                else if (!missionStatus.engle.won)
                    substate = 1200;
            }
            else if (sel == 2)
            {
                if (missionStatus.guin.captured)
                    substate = GAMESUBST_GO_TO_RESCUE;
                else if (!missionStatus.guin.won)
                    substate = 1300;
            }
            else if (sel == 3)
            {
                if (missionStatus.huxley.captured)
                    substate = GAMESUBST_GO_TO_RESCUE;
                else if (!missionStatus.huxley.won)
                    substate = 1400;
            }
            
            if (substate != _prevSubstate)
                scrSfx(soundMapSelect, 50);
        }
    }
}
