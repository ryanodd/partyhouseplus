if (global.g06_inCutscene)
{
    with (oCutsceneControl)
        skipping = 0;
    
    exit;
}

global.solutionState = false;

if (room == rm06_Golfania2)
{
    var _xview = camera_get_view_x(view_get_camera(0));
    var _yview = camera_get_view_y(view_get_camera(0));
    var _solBuff = 192;
    
    if (_xview > (832 - _solBuff) && _xview < (832 + _solBuff) && _yview > (1844 - _solBuff) && _yview < (1844 + _solBuff))
        global.solutionState = true;
    
    with (o06_Falls)
    {
        if (x < (_xview + 384) && (x + (16 * image_xscale)) > _xview && y < (_yview + 216) && (y + (16 * image_yscale)) > _yview)
            visible = true;
        else
            visible = false;
    }
}

if (safeZone)
{
    if (safeZoneCount == 0)
    {
        if (golfStrokes < 15)
        {
            scr06_GainStrokes(1, false);
            safeZoneCount = safeZoneCountMax;
        }
        else
        {
            for (var i = 0; i < 15; i++)
            {
                birdie[i] = 0;
                eagle[i] = 0;
            }
        }
    }
    else
    {
        safeZoneCount--;
    }
}

if (zoneCount > 0)
    zoneCount--;

if (instance_exists(o06_zPlayer) && o06_zPlayer.miscCount <= 1)
{
    var _zone = scr06_UpdateZoneName(o06_zPlayer.x, o06_zPlayer.y);
    
    if (_zone == "")
    {
        if (zoneCount == 0)
            currentZone = undefined;
    }
    else if (currentZone != _zone)
    {
        if (!position_meeting(o06_zPlayer.launchX, o06_zPlayer.launchY, o06_Water))
        {
            currentZone = _zone;
            str_current_zone = scrString(_zone);
            zoneCount = zoneCountMax;
        }
    }
}

if (global.g06_game_state == UnknownEnum.Value_m99)
{
    if (tGameOver == 0)
        scrBGM(bgm06_stingLose, false);
    
    if (tGameOver++ >= 350)
    {
        scrSaveGame(0);
        instance_destroy();
        scr06_Init();
        room_goto(global.mGameRoom[global.currGame]);
    }
}

enum UnknownEnum
{
    Value_m99 = -99
}
