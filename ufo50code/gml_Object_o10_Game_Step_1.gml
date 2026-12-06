if (global.cheatID == 2)
{
    boss = -4;
    
    with (o10__Enemy)
    {
        if (boss)
            state = 0;
    }
}

if (state == 2)
{
    if (instance_exists(o10_Player) && o10_Player.state >= 100)
        set_xview(round(approach(camera_get_view_x(view_get_camera(0)), clamp(o10_Player.x - 192, 0, room_width - 384), 1)));
}

if (state == -100)
{
    scrBGM(bgm10_intro);
    bgmState = BGM_STATE_CUTSCENE;
    playerType = 0;
    var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
    
    with (obj)
    {
        image = s10_cutIntro;
        imageEnd = 6;
        imageLen[0] = 1;
        imageLen[1] = 1;
        imageLen[2] = 1;
        imageLen[3] = 1;
        imageLen[4] = 1;
        imageLen[5] = 1;
        var _str = scrStringSplit("intro_1", 42, 3);
        str1[0] = _str[0];
        str2[0] = _str[1];
        str3[0] = _str[2];
        _str = scrStringSplit("intro_2", 42, 3);
        str1[1] = _str[0];
        str2[1] = _str[1];
        str3[1] = _str[2];
        _str = scrStringSplit("intro_3", 42, 3);
        str1[2] = _str[0];
        str2[2] = _str[1];
        str3[2] = _str[2];
        _str = scrStringSplit("intro_4", 42, 3);
        str1[3] = _str[0];
        str2[3] = _str[1];
        str3[3] = _str[2];
        _str = scrStringSplit("intro_5", 42, 3);
        str1[4] = _str[0];
        str2[4] = _str[1];
        str3[4] = _str[2];
        _str = scrStringSplit("intro_6", 42, 3);
        str1[5] = _str[0];
        str2[5] = _str[1];
        str3[5] = _str[2];
    }
    
    state = -99;
}
else if (state == -99)
{
    if (!instance_exists(oDCut))
    {
        muteBGM();
        bgmState = BGM_STATE_OFF;
        state = 0;
        scrResetSpeedRun();
    }
}
else if (state == 100)
{
    scrBGM(bgm10_intro);
    bgmState = BGM_STATE_CUTSCENE;
    playerType = 0;
    var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
    
    with (obj)
    {
        image = s10_cutEnd;
        imageEnd = 5;
        imageLen[0] = 1;
        imageLen[1] = 1;
        imageLen[2] = 1;
        imageLen[3] = 1;
        imageLen[4] = 2;
        var _str = scrStringSplit("outro_gold_1", 42, 3);
        str1[0] = _str[0];
        str2[0] = _str[1];
        str3[0] = _str[2];
        _str = scrStringSplit("outro_gold_2", 42, 3);
        str1[1] = _str[0];
        str2[1] = _str[1];
        str3[1] = _str[2];
        _str = scrStringSplit("outro_gold_3", 42, 3);
        str1[2] = _str[0];
        str2[2] = _str[1];
        str3[2] = _str[2];
        _str = scrStringSplit("outro_gold_4", 42, 3);
        str1[3] = _str[0];
        str2[3] = _str[1];
        str3[3] = _str[2];
        _str = scrStringSplit("outro_gold_5", 42, 3);
        str1[4] = _str[0];
        str2[4] = _str[1];
        str3[4] = _str[2];
        _str = scrStringSplit("outro_gold_6", 42, 3);
        str1[5] = _str[0];
        str2[5] = _str[1];
        str3[5] = _str[2];
    }
    
    state += 1;
}
else if (state == 101)
{
    if (!instance_exists(oDCut))
    {
        var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
        
        with (obj)
        {
            style = 2;
            scrollX = 192;
            scrollLines = 40;
            scrollMax = scrollLines;
            scrollCentered = true;
            scrollSpeed = 0.15;
            
            for (n = 0; n < scrollLines; n++)
            {
                strScroll[n] = scrStringManual("game_credits_10_" + string(n + 1), 0);
                strScroll[n] = string_even(strScroll[n], 3);
            }
        }
        
        state += 1;
    }
}
else if (state == 102)
{
    if (!instance_exists(oDCut))
    {
        state += 1;
        miscCount = 60;
    }
}
else if (state == 103)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        scrGetInput(0);
        
        if (fire2pressed)
        {
            scrExitToTitleScreen();
            instance_destroy();
            exit;
        }
    }
}
else if (state == 104)
{
    scrBGM(bgm10_intro);
    bgmState = BGM_STATE_CUTSCENE;
    playerType = 0;
    var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
    
    with (obj)
    {
        image = s10_cutEnd2;
        imageEnd = 6;
        imageLen[0] = 1;
        imageLen[1] = 1;
        imageLen[2] = 1;
        imageLen[3] = 1;
        imageLen[4] = 1;
        imageLen[5] = 2;
        var _str = scrStringSplit("outro_cherry_1", 42, 3);
        str1[0] = _str[0];
        str2[0] = _str[1];
        str3[0] = _str[2];
        _str = scrStringSplit("outro_cherry_2", 42, 3);
        str1[1] = _str[0];
        str2[1] = _str[1];
        str3[1] = _str[2];
        _str = scrStringSplit("outro_cherry_3", 42, 3);
        str1[2] = _str[0];
        str2[2] = _str[1];
        str3[2] = _str[2];
        _str = scrStringSplit("outro_cherry_4", 42, 3);
        str1[3] = _str[0];
        str2[3] = _str[1];
        str3[3] = _str[2];
        _str = scrStringSplit("outro_cherry_5", 42, 3);
        str1[4] = _str[0];
        str2[4] = _str[1];
        str3[4] = _str[2];
        _str = scrStringSplit("outro_cherry_6", 42, 3);
        str1[5] = _str[0];
        str2[5] = _str[1];
        str3[5] = _str[2];
        _str = scrStringSplit("outro_cherry_7", 42, 3);
        str1[6] = _str[0];
        str2[6] = _str[1];
        str3[6] = _str[2];
    }
    
    state = 101;
}

var _inBossPhase = instance_exists(boss);

if (bgmState == BGM_STATE_OFF || bgmState == BGM_STATE_SURFACE || bgmState == BGM_STATE_EXPLORE)
{
    if (!bgmTrig)
    {
        if (tBgm > 0)
        {
            tBgm--;
        }
        else if (instance_exists(o10_Player) && !global.g10_playerIsDead)
        {
            switch (room)
            {
                case rm10_SubHunt:
                    if (o10_Player.y < 72 || point_in_rectangle(o10_Player.x, o10_Player.y, 0, 0, 276, 336) || point_in_rectangle(o10_Player.x, o10_Player.y, 1952, 0, 2080, 180) || point_in_rectangle(o10_Player.x, o10_Player.y, 2080, 0, 2464, 256))
                    {
                        scrBGM(bgmSurface[surfaceWaveCycle], false);
                        surfaceWaveCycle = ++surfaceWaveCycle % 2;
                        tBgm = 750;
                        bgmState = BGM_STATE_SURFACE;
                    }
                    else
                    {
                        scrBGM(bgm10_stage01);
                        bgmTrig = true;
                        bgmState = BGM_STATE_EXPLORE;
                    }
                    
                    break;
                
                case rm10_SubHunt2:
                    scrBGM(bgm10_stage02);
                    bgmTrig = true;
                    bgmState = BGM_STATE_EXPLORE;
                    break;
                
                case rm10_SubHunt3:
                    if (!lightSys)
                        scrBGM(bgm10_dark);
                    else
                        scrBGM(bgm10_stage03);
                    
                    bgmTrig = true;
                    bgmState = BGM_STATE_EXPLORE;
                    break;
            }
        }
    }
    
    if (_inBossPhase)
    {
        scrBGM(bgm10_boss);
        bgmState = BGM_STATE_BOSS;
    }
}
else if (bgmState == BGM_STATE_BOSS)
{
    if (!_inBossPhase)
    {
        tBgm = 0;
        bgmTrig = false;
        bgmState = BGM_STATE_EXPLORE;
    }
}
else if (bgmState == BGM_STATE_AFTERMATH)
{
    if (!bgmTrig)
    {
        scrBGM(bgm10_aftermath);
        bgmTrig = true;
    }
}

if (bossCount > 0)
{
    with (boss)
    {
        if (!scrOnScreenEx(240))
            other.bossCount = 0;
        else if (!scrOnScreenEx(64))
            other.bossCount--;
    }
    
    if (!instance_exists(boss))
        bossCount = 0;
    
    with (o10__Enemy)
    {
        if (!boss)
            continue;
        
        if (id == other.boss)
            continue;
        
        if (!scrOnScreenEx(max(sprite_get_width(sprite_index), sprite_get_height(sprite_index))))
        {
            invincibility = -600;
            state = 0;
            
            if (object_index == o10_eMorayHead || object_index == o10_eBossShark)
            {
                var _px = path_get_point_x(myPath, myPathCurrPoint);
                var _py = path_get_point_y(myPath, myPathCurrPoint);
                x = _px;
                y = _py;
                xstart = x;
                ystart = y;
            }
            
            x = xstart;
            y = ystart;
        }
    }
}
else if (state != -1 && boss != -4)
{
    with (boss)
    {
        state = 0;
        warningRange = 0;
        warningTime = 0;
        invincibility = -1200;
        x = xstart;
        y = ystart;
    }
    
    boss = -4;
    scr10_DrPopup(scrStringSplit("boss_lostFocus", 30, 2), 7, -1, true);
}

var _object_list;

switch (room)
{
    case rm10_SubHunt:
        _object_list = instance_control_area1;
        break;
    
    case rm10_SubHunt2:
        _object_list = instance_control_area2;
        break;
    
    case rm10_SubHunt3:
        _object_list = instance_control_area3;
        break;
    
    default:
        _object_list = [];
}

var n = array_length(_object_list);

for (var i = 0; i < n; i++)
    instance_deactivate_object(_object_list[i]);

var _margin = 128;
var _x = camera_get_view_x(view_get_camera(0)) - _margin;
var _y = camera_get_view_y(view_get_camera(0)) - _margin;
var _w = 384 + (_margin * 2);
var _h = 216 + (_margin * 2);
instance_activate_region(_x + 1, _y + 1, _w - 1, _h - 1, true);
instance_activate_object(o10_eBossShark);
instance_activate_object(o10_eOcto);
instance_activate_object(o10_eNautilus);
instance_activate_object(o10_eMorayHead);
instance_activate_object(o10_eMorayBody);
instance_activate_object(o10_eAlien);
instance_activate_object(o10_eVampire);

if (!instance_exists(o10_Player))
{
    with (o10__Item)
    {
        if (o10_Game.itemsCollected[itemID] == 3)
            o10_Game.itemsCollected[itemID] = 0;
        
        set_depth();
    }
    
    with (o10_ChainBlock)
    {
        if (!place_meeting(x, y, obj_floor))
            visible = true;
    }
    
    if (global.cheatID == 1)
    {
        itemCapacity = 4;
        has_missileSys = true;
        has_radarSys = true;
        has_busterSys = true;
        has_chargeSys = true;
        has_fuelSys = true;
        has_boostSys = true;
        has_armorSys = true;
        has_lightSys = true;
        has_drillSys = true;
        has_aimSys = true;
        fuelTanksMax = 24;
        fuelTanks = fuelTanksMax;
        torpRange = 20;
        fuelTanksLerp = fuelTanksMax;
        currFuelLerp = fuelMax;
        collectedEggs = 20;
    }
    
    if (room == rm10_SubHunt && roomPrev == rm10_SubHunt)
    {
        var _player_x;
        
        if (startBase == 0)
            _player_x = 96;
        else
            _player_x = 2416;
        
        instance_create(_player_x, 64, o10_Player);
        set_view(o10_Player.x - 192, 0);
        
        if (fuelSys)
            fuelMax = 1500;
        else
            fuelMax = 1000;
        
        currFuel = fuelMax;
    }
    else
    {
        var _transition_type, _view_y, _player_y;
        
        if (room == rm10_SubHunt && roomPrev == rm10_SubHunt2)
        {
            _transition_type = 10;
            _view_y = room_height - 216;
            _player_y = room_height - 16;
        }
        else if (room == rm10_SubHunt2 && roomPrev == rm10_SubHunt3)
        {
            _transition_type = 10;
            _view_y = room_height - 216;
            _player_y = room_height - 16;
        }
        else if (room == rm10_SubHunt2 && roomPrev == rm10_SubHunt)
        {
            _transition_type = 9;
            _view_y = 0;
            _player_y = 16;
        }
        else if (room == rm10_SubHunt3 && roomPrev == rm10_SubHunt2)
        {
            _transition_type = 9;
            _view_y = 0;
            _player_y = 16;
        }
        else
        {
            _transition_type = 9;
            _view_y = 0;
            _player_y = 16;
        }
        
        scrTransition(_transition_type, 20, global.palette[24], -10000, true);
        set_view(view_xprevious, _view_y);
        instance_create(px, _player_y, o10_Player);
    }
    
    global.g10_playerIsDead = false;
    n = array_length(carry);
    
    with (o10_Player)
    {
        for (var i = 0; i < n; i++)
        {
            var _item = o10_Game.carry[i];
            
            if (is_struct(_item))
            {
                _item.x = x;
                _item.y = y;
            }
        }
    }
}
else if (room != roomPrev)
{
    scrTransition(10 - (o10_Player.y > room_height), 20, global.palette[24], -10000, true);
    
    with (o10__Item)
        set_depth();
    
    with (o10_ChainBlock)
    {
        if (!place_meeting(x, y, obj_floor))
            visible = true;
    }
    
    with (o10_Player)
    {
        y = clamp(y, 16, room_height - 16);
        x = other.px;
        yVel = 0;
        xVel = 0;
        dashing = false;
        dashTime = 0;
    }
    
    roomPrev = room;
}

view_xprevious = camera_get_view_x(view_get_camera(0));
view_yprevious = camera_get_view_y(view_get_camera(0));

if (state == -1)
{
    scrGetInput(0);
    var _next = false;
    n = array_length(carry);
    
    if (fire2pressed)
    {
        if (!deathEnding)
        {
            deathEnding = true;
            o10_Player.deadCount = max(o10_Player.deadCount, 30);
        }
        
        if (o10_Player.deadCount >= max(30, (n + 2) * 30))
            _next = true;
    }
    
    with (o10_Player)
    {
        if (deadCount > ((n + 4) * 30) && other.deathEnding)
            _next = true;
    }
    
    if (_next)
    {
        with (o10__Enemy)
            instance_destroy();
        
        with (o10__EnemyShot)
            instance_destroy();
        
        state = -2;
    }
}

if (state == -2)
{
    if (t++ >= 30)
    {
        t = 0;
        n = array_length(carry);
        
        for (var i = 0; i < n; i++)
        {
            var _item = carry[i];
            
            if (_item.item_type == UnknownEnum.Value_14 && _item.item_id != -1)
                itemsCollected[carry[i].item_id] = 3;
        }
        
        scrSaveGame(0);
        state = -3;
    }
}

if (state == -3)
{
    if (gameOverTime == 0)
    {
        mute(sfx_explosion01);
        scrSfxLoop(sfx_engine_loop00, 80);
    }
    else if (gameOverTime == 79)
    {
        mute(sfx_engine_loop00);
    }
    else if (gameOverTime == 89)
    {
        scrSfx(sfx_switch00, 70);
    }
    else if (gameOverTime == 99)
    {
        scrSfxLoop(sfx_engine_loop00, 80);
    }
    
    gameOverTime++;
    
    if (gameOverTime > gameOverTimeMax)
    {
        mute(sfx_engine_loop00);
        muteBGM();
        bgmState = BGM_STATE_OFF;
        global.g10_playerIsDead = true;
        instance_destroy();
        room_goto(rm10_SubHunt);
    }
}

if (state != 2 && !instance_exists(oDCut))
{
    if (postBossTransition)
    {
        scrTransition(8, 20, global.palette[0], -10000, true);
        postBossTransition = false;
        postStoryTransition = 2;
        spawnBosses = true;
    }
    else if (postDeathTransition)
    {
        scrTransition(10, 20, global.palette[24], -10000, true);
        postDeathTransition = false;
        spawnBosses = true;
    }
    else if (postStoryTransition && scrTransitionDone())
    {
        if (!global.textboxExists)
        {
            scrSfx(sfx_transition00, 50);
            var _t = string_line_breaks(story_text[storyCurr], 32, 3);
            scrDrawTextBoxEx(48, 76, 288, 64, 0, _t[0], _t[1], _t[2]);
            storyCurr = UnknownEnum.Value_14;
            
            if (postStoryTransition == 1)
            {
                postStoryTransition = -1;
            }
            else if (postStoryTransition == 2)
            {
                postStoryTransition = 0;
                o10_Player.state = 100;
            }
            else if (postStoryTransition == 3)
            {
                postStoryTransition = -2;
            }
        }
    }
    else if (postStoryTransition == -1 && !global.textboxExists)
    {
        postStoryTransition = 0;
        state = 2;
    }
    else if (postStoryTransition == -2 && !global.textboxExists)
    {
        postStoryTransition = 0;
        state = 0;
    }
}

if (dialog_curr[0] == "")
{
    drSoundTrig = 1;
}
else if (drSoundTrig == 1)
{
    scrSfx(sfx_comm00, 60);
    drSoundTrig = 0;
}

enum UnknownEnum
{
    Value_14 = 14
}
