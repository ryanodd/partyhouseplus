if (intro < 2 && instance_exists(oDCut))
{
    var _scene = 0;
    
    with (oDCut)
        _scene = currText;
    
    with (oTextBox)
    {
        if (_scene > 1 && soundText == -1)
        {
            soundText = sfx_text_loop08;
            scrSfxLoop(soundText, soundTextPriority);
        }
        else if (_scene == 1)
        {
            autoClose = true;
        }
    }
}

if (scr07_CheckEnemyFreeze(true, true, false))
{
    if (o07_Player.sprite_index == s07_pRespawn || o07__Game.state == 1)
        state = -2;
    
    exit;
}

if (intro < 2)
{
    if (intro == 0 && !scrOnScreenEx(32))
        exit;
    else
        scr07_BossXCutscene();
    
    exit;
}
else
{
    active = true;
    visible = true;
}

event_inherited();

if (!on_ground && state != UnknownEnum.Value_m99)
{
    if (!flip)
        vspd = approach(vspd, S_MAX_V, S_GRAVITY);
    else
        vspd = approach(vspd, -S_MAX_V, S_GRAVITY);
    
    exit;
}

scr07_BossXPhase1();
scr07_BossXRoom().update();

enum UnknownEnum
{
    Value_m99 = -99
}
