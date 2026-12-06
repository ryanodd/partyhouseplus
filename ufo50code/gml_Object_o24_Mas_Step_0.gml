var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));

if (tLifeRefill > 0)
    tLifeRefill--;

if (tWeaponGet > 0)
    tWeaponGet--;

if (tScreenShake > 0)
    tScreenShake--;

if (tBgmStart != -1)
{
    if (tBgmStart-- == 0)
    {
        tBgmStart = -1;
        mute(soundPlayerRevive);
        mute(soundPlayerWarp);
        scrBGM(zoneBgm[currZone]);
    }
}

global.solutionState = false;

if (state == 1)
{
    with (o24_eTroll)
    {
        if (x >= _xview && x < (_xview + 384))
            global.solutionState = true;
    }
}

if (timerActive)
{
    tTimer++;
    
    if (global.g24_deaths >= 6)
        tTimer++;
    
    if (tTimer >= 100)
    {
        if (global.g24_time > 0)
        {
            tTimer = 0;
            global.g24_time = max(global.g24_time - 1, 0);
        }
        else
        {
            tTimer = 60;
            var _enemySide = scrIRandomRange(0, 3);
            var _xEnemy, _yEnemy;
            
            switch (_enemySide)
            {
                case 0:
                    _xEnemy = _xview + 384 + 16;
                    _yEnemy = scrIRandomRange(_yview + 24, (_yview + 216) - 24);
                    break;
                
                case 1:
                    _xEnemy = scrIRandomRange(_xview + 24, (_xview + 384) - 24);
                    _yEnemy = _yview - 16;
                    break;
                
                case 2:
                    _xEnemy = _xview - 16;
                    _yEnemy = scrIRandomRange(_yview + 24, (_yview + 216) - 24);
                    break;
                
                case 3:
                    _xEnemy = scrIRandomRange(_xview + 24, (_xview + 384) - 24);
                    _yEnemy = _yview + 216 + 16;
                    break;
            }
            
            var espawn = instance_create(_xEnemy, _yEnemy, o24_eTimedemon);
            espawn.type = _enemySide;
            espawn.visible = true;
        }
    }
}

if (state == 20)
{
    if (global.g24_warp == 0)
    {
        p1 = instance_create(global.g24_xSpawn, global.g24_ySpawn, o24_Player);
        
        with (p1)
        {
            deathBounce = 3;
            depth = 40;
            introDeath = true;
            state = 9;
        }
        
        state = 21;
    }
    else
    {
        p1 = instance_create(global.g24_xSpawn, global.g24_ySpawn, o24_Player);
        timerActive = true;
        
        if (global.g24_warp < 2)
            currZone = UnknownEnum.Value_0;
        else if (global.g24_warp < 5)
            currZone = UnknownEnum.Value_1;
        else if (global.g24_warp < 8)
            currZone = UnknownEnum.Value_2;
        else if (global.g24_warp < 11)
            currZone = UnknownEnum.Value_3;
        else if (global.g24_warp < 15)
            currZone = UnknownEnum.Value_4;
        else
            currZone = UnknownEnum.Value_5;
        
        state = 0;
    }
    
    scr24_SetVisibility(currZone);
    
    if (inRecordOrPlayback())
        o24_Player.weaponCurr = weaponCurr;
}

if (state == 9)
{
    t++;
    
    if (t == 60)
    {
        scrBGM(bgm24_stingLose, false);
    }
    else if (t == 360)
    {
        scrSaveGame(0);
        scrHighscore(global.currGameID, global.g24_score, -1);
        scrExitToTitleScreen();
    }
}

if (state >= 80 && state < 90)
    event_user(1);

if (state >= 90 && state < 100)
    event_user(2);

if (state == 0)
    event_user(5);

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_4,
    Value_5
}
