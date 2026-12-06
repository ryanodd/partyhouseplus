if (keyboard_check_pressed(ord("0")))
{
    if (state == 0)
    {
        if (keyboard_check(vk_shift))
        {
            o45__Game.missionStatus.octavio.won = true;
            o45__Game.missionStatus.engle.won = true;
            o45__Game.missionStatus.guin.won = true;
            o45__Game.missionStatus.huxley.won = true;
            
            with (o45_MapNode)
                won = true;
        }
        else
        {
            o45__Game.missionStatus.octavio.won = true;
            o45__Game.missionStatus.engle.won = true;
            o45__Game.missionStatus.guin.won = true;
            o45__Game.missionStatus.huxley.won = true;
            o45__Game.missionStatus.octavio.captured = true;
            o45__Game.missionStatus.engle.captured = true;
            o45__Game.missionStatus.guin.captured = false;
            o45__Game.missionStatus.huxley.captured = true;
            
            with (o45_MapNode)
                won = true;
        }
        
        substate = GAMESUBST_RETURN_TO_MAP;
        sel = 0;
    }
    else if (room == rm45_CyberOwls)
    {
        state = 100;
        miscCount = 160;
    }
    else if (verify(o45_eFinalTank))
    {
        with (o45_eFinalTank)
            hp = 0;
    }
    else if (verify(o45_eFinalTank))
    {
        with (o45_eSki)
            hp = 0;
    }
    else
    {
        if (state == 1)
        {
            state = 101;
            miscCount = 160;
        }
        
        if (state == 2)
        {
            state = 103;
            miscCount = 160;
        }
        
        if (state == 4)
        {
            state = 102;
            miscCount = 160;
        }
    }
}

if (keyboard_check_pressed(ord("1")))
{
    if (state == 1)
    {
    }
    else if (state == 2)
    {
    }
    else if (state == 3)
    {
        if (keyboard_check(vk_shift))
        {
            tranqs = max(tranqs - 3, 0);
            bullets = max(bullets - 3, 0);
            grenades = max(grenades - 3, 0);
            stunNades = max(stunNades - 3, 0);
            cardRed = 0;
            cardGreen = 0;
            cardBlue = 0;
        }
        else
        {
            tranqs = min(tranqs + 3, 99);
            bullets = min(bullets + 3, 99);
            grenades = min(grenades + 3, 99);
            stunNades = min(stunNades + 3, 99);
            cardRed = 1;
            cardGreen = 1;
            cardBlue = 1;
        }
    }
    else if (state == 4)
    {
    }
    
    hp = hpMax;
    
    if (keyboard_check(vk_shift))
        recoveriesExtra = 0;
    else
        recoveriesExtra = 9;
}

if (keyboard_check_pressed(ord("2")))
{
    if (room == rm45_CyberOwls)
    {
        scr45_MissionReset();
        scr45_MissionStart(1);
    }
    else
    {
        scr45_MissionReset();
        scr45_MissionStart(11);
    }
}

if (keyboard_check_pressed(ord("3")))
{
    if (room == rm45_CyberOwls)
    {
        scr45_MissionReset();
        scr45_MissionStart(2);
    }
    else
    {
        scr45_MissionReset();
        scr45_MissionStart(12);
    }
}

if (keyboard_check_pressed(ord("4")))
{
    if (room == rm45_CyberOwls)
    {
        scr45_MissionReset();
        scr45_MissionStart(3);
    }
}

if (keyboard_check_pressed(ord("5")))
{
    if (room == rm45_CyberOwls)
    {
        scr45_MissionReset();
        scr45_MissionStart(4);
    }
    else
    {
        scr45_MissionReset();
        scr45_MissionStart(14);
    }
}

if (keyboard_check_pressed(ord("6")))
{
    charSelected = sel;
    scr45_MissionStart(-1);
}

if (keyboard_check_pressed(ord("7")))
{
}

if (keyboard_check_pressed(ord("8")))
{
}

if (keyboard_check_pressed(ord("9")))
{
}

with (o45_as_BlockShiftHorz)
{
    if (keyboard_check_pressed(vk_enter))
    {
        with (o45_as_BlockShiftHorz)
            event_perform(ev_alarm, 1);
        
        with (o45_as_BlockShiftVert)
            event_perform(ev_alarm, 1);
    }
}

with (o45_as_BlockShiftVert)
{
    if (keyboard_check_pressed(vk_enter))
    {
        with (o45_as_BlockShiftHorz)
            event_perform(ev_alarm, 1);
        
        with (o45_as_BlockShiftVert)
            event_perform(ev_alarm, 1);
    }
    
    if (keyboard_check_pressed(vk_shift))
    {
        with (o45__pAsimov)
        {
            y = o45__Game.areaY + 64;
            x = o45__Game.areaX + 80;
        }
    }
}
