if (o45__Game.state == -99 || o45__Game.state >= 100)
{
    if (!on_ground)
        vspd = approach(vspd, S_MAX_V, S_GRAVITY);
    
    exit;
}

if (o45__Game.state != 1)
    exit;

if (aes_intro < 100)
{
    scrGetInput(0);
    visible = true;
    hspd = 0;
    vspd = 0;
    chargeCount = 0;
    
    if (aes_intro < 32 && o45__Game.currLevel == 0 && (aes_dialog == -1 || aes_dialog == 0 || aes_dialog == 3))
    {
        x = o45__Game.areaX + min(aes_intro * 2, 64);
        y = (o45__Game.areaY + o45__Game.areaHeight) - 32;
        sprite_index = s45_pAsimovWalk;
        image_speed = 0.2;
    }
    else if (fellInPit)
    {
        sprite_index = s45_pAsimovStanding;
        image_index = 0;
    }
    else
    {
        sprite_index = s45_pAsimovStand;
    }
    
    repeat (16)
    {
        if (place_meeting(x, y, obj_floor))
            y -= 8;
        else
            break;
    }
    
    if (aes_intro < 60)
    {
        state = 0;
        blink = 0;
        stunned = false;
        blinkToggle = true;
        invincibility = 0;
    }
    
    if (aes_intro == -1)
        aes_dialog = o45__Game.missionStatus.octavio.failed ? -1 : 0;
    
    if (o45__Game.modeTransition > 0 && (aes_dialog == -1 || aes_dialog == 0 || aes_dialog == 3) && o45__Game.currLevel == 0)
    {
        x = camera_get_view_x(view_get_camera(0)) - 64;
        y = floor(camera_get_view_y(view_get_camera(0)) + 129.6);
        exit;
    }
    
    var _skipIntro = false;
    
    if (fire1pressed)
        _skipIntro = true;
    
    _skipIntro = false;
    
    if (_skipIntro && aes_intro < 99)
    {
        with (oTextBox)
            instance_destroy();
        
        aes_intro = 99;
    }
    
    if (!instance_exists(oTextBox))
    {
        var _bgmMute = false;
        aes_intro++;
        
        switch (aes_dialog)
        {
            case -2:
                break;
            
            case -1:
                if (aes_intro == 50)
                    scr45_DialogueBox(2, scrString("octavio_mission_fail_intro"), true);
                
                break;
            
            case 0:
                if (aes_intro == 50)
                    scr45_DialogueBox(1, scrString("octavio_mission1_intro_1"), true);
                
                if (aes_intro == 51)
                    scr45_DialogueBox(2, scrString("octavio_mission1_intro_2"), true);
                
                if (aes_intro == 52)
                    scr45_DialogueBox(1, scrString("octavio_mission1_intro_3"), true);
                
                with (o45_aDumpsterTop)
                {
                    closed = false;
                    contains = -4;
                    image_index = 0;
                    depth = 400;
                }
                
                break;
            
            case 1:
                if (aes_intro == 50)
                {
                    scr45_DialogueBox(6, scrString("octavio_mission1_boss_1"), true);
                    _bgmMute = true;
                }
                
                if (aes_intro == 51)
                    scr45_DialogueBox(2, scrString("octavio_mission1_boss_2"), true);
                
                break;
            
            case 2:
                if (aes_intro == 50)
                {
                    scr45_DialogueBox(2, scrString("octavio_mission1_complete_1"), true);
                    _bgmMute = true;
                }
                
                if (aes_intro == 51)
                    scr45_DialogueBox(1, scrString("octavio_mission1_complete_2"), true);
                
                if (aes_intro == 52 || _skipIntro)
                {
                    o45__Game.state = 100;
                    o45__Game.miscCount = 160;
                }
                
                if (aes_intro >= 53)
                    aes_intro = 53;
                
                break;
            
            case 3:
                if (aes_intro == 50)
                    scr45_DialogueBox(2, scrString("octavio_mission2_intro_1"), true);
                
                if (aes_intro == 51)
                    scr45_DialogueBox(3, scrString("octavio_mission2_intro_2"), true);
                
                if (aes_intro == 52)
                    scr45_DialogueBox(3, scrString("octavio_mission2_intro_3"), false);
                
                break;
            
            case 4:
                if (aes_intro == 50)
                {
                    scr45_DialogueBox(2, scrString("octavio_mission2_boss_1"), true);
                    _bgmMute = true;
                }
                
                if (aes_intro == 51)
                    scr45_DialogueBox(11, scrString("octavio_mission2_boss_2"), true);
                
                break;
            
            case 5:
                if (aes_intro == 50)
                {
                    scr45_DialogueBox(2, scrString("octavio_mission2_complete_1"), true);
                    _bgmMute = true;
                }
                
                if (aes_intro == 99 || _skipIntro)
                {
                    o45__Game.state = 101;
                    o45__Game.miscCount = 80;
                }
                
                if (aes_intro >= 120)
                    aes_intro = 120;
                
                break;
        }
        
        if (_bgmMute)
        {
            with (o45__Game)
            {
                muteBGM();
                bgmTrig = false;
            }
        }
    }
    
    var _bgmSet = 0;
    
    if ((aes_dialog == 0 || aes_dialog == -1) && (aes_intro == 53 || _skipIntro))
        _bgmSet = 1;
    else if (aes_dialog == 3 && (aes_intro == 53 || _skipIntro))
        _bgmSet = 2;
    else if (aes_dialog == 1 && (aes_intro == 52 || _skipIntro))
        _bgmSet = 3;
    else if (aes_dialog == 4 && (aes_intro == 52 || _skipIntro))
        _bgmSet = 3;
    
    with (o45__Game)
    {
        if (!bgmTrig && _bgmSet != 0)
        {
            if (_bgmSet == 1)
            {
                scrSfx(soundMissionStart, 80, false, false);
                tBgm = tBgmMax;
                bgmQued = bgm45_modeSidescroller;
            }
            else if (_bgmSet == 2)
            {
                scrBGM(bgm45_modeSidescroller);
            }
            else if (_bgmSet == 3)
            {
                scrBGM(bgm45_boss);
            }
            
            bgmTrig = true;
        }
    }
    
    if (blink > 0)
        blink -= 1;
    else
        blinkToggle = true;
    
    exit;
}

fellInPit = false;

if (scr45_OctavioScenes())
{
    blink = 0;
    blinkToggle = true;
    attacking = false;
    exit;
}

var door = instance_place(x, y, o45_as_ElevatorDoor);

if (instance_exists(door))
{
    if (door.image_index == 3 && on_ground && !crouching)
    {
        blinkToggle = true;
        exit;
    }
}

invincibility = max(invincibility - 1, 0);

if (blink > 0)
    blink -= 1;
else
    blinkToggle = true;

if (((y > (camera_get_view_y(view_get_camera(0)) + 216 + 16) && !on_ground) || (y > (camera_get_view_y(view_get_camera(0)) + 216) && on_ground)) && o45__Game.hp > 0)
{
    with (o45__Game)
        scrSfx(soundFallIntoPit, 70, false, false);
    
    o45__Game.hp -= 2;
    
    if (o45__Game.hp > 0 || recoveries > 0 || o45__Game.recoveriesExtra > 0)
    {
        sprite_index = s45_pAsimovStanding;
        image_index = 0;
        x = respawn_x;
        y = respawn_y;
        hspd = 0;
        vspd = 0;
        stunned = false;
        fellInPit = true;
        invincibility = 30;
        chargeCount = 0;
        blink = 40;
        aes_intro = 70;
        alarm[11] = 1;
        
        if (!scrOnScreenEx(-16))
        {
            set_xview(min(camera_get_view_x(view_get_camera(0)), clamp(x - 192, o45__Game.areaX, (o45__Game.areaX + o45__Game.areaWidth) - o45__Game.screenWidth)));
            o45__Game.camTrack = respawn_camPos;
        }
        
        if (o45__Game.hp <= 0)
        {
            if (o45__Game.recoveriesExtra > 0)
                o45__Game.recoveriesExtra--;
            else
                recoveries--;
            
            visible = true;
            o45__Game.hp = o45__Game.hpMax;
            o45__Game.deaths += 1;
            o45__Game.missionDeaths += 1;
            
            with (instance_create(x, y - 16, o45_Alert))
                sprite_index = s45_OwlMedal;
        }
        
        with (o45_as_BlockShiftHorz)
            event_perform(ev_alarm, 1);
        
        with (o45_as_BlockShiftVert)
            event_perform(ev_alarm, 1);
        
        exit;
    }
    else
    {
        o45__Game.hp = 0;
        invincibility = 999;
        stunned = true;
        o45__Game.deaths += 1;
        o45__Game.missionDeaths += 1;
        scr45_MissionFail();
    }
}

if (stunned)
{
    x = clamp(x, camera_get_view_x(view_get_camera(0)), camera_get_view_x(view_get_camera(0)) + 384);
    attacking = false;
    invincibility = 999;
    state = 0;
    
    if (on_ground || y >= (o45__Game.areaY + o45__Game.areaHeight + 64))
    {
        hspd = approach(hspd, 0, 0.5);
        sprite_index = s45_pAsimovHit;
        
        if (vspd >= 1 && y < (o45__Game.areaY + o45__Game.areaHeight + 64))
        {
            on_ground = false;
            vspd = -vspd * 0.8;
        }
        else
        {
            vspd = 0;
            
            if ((o45__Game.recoveriesExtra + recoveries) > 0 && o45__Game.buttonDelay == 0 && o45__Game.state != -99)
            {
                with (o45__Game)
                    scrSfx(soundRevive, 70);
                
                if (o45__Game.recoveriesExtra > 0)
                    o45__Game.recoveriesExtra--;
                else
                    recoveries--;
                
                x = respawn_x;
                y = respawn_y;
                hspd = 0;
                vspd = 0;
                stunned = false;
                invincibility = 120;
                chargeCount = 0;
                blink = 120;
                alarm[11] = 1;
                o45__Game.hp = o45__Game.hpMax;
                o45__Game.deaths += 1;
                o45__Game.missionDeaths += 1;
                
                if (!(o45__Game.currLevel == 0 && camera_get_view_x(view_get_camera(0)) == 1920) && !scrOnScreenEx(-16))
                {
                    set_xview(min(camera_get_view_x(view_get_camera(0)), clamp(x - 192, o45__Game.areaX, (o45__Game.areaX + o45__Game.areaWidth) - o45__Game.screenWidth)));
                    o45__Game.camTrack = respawn_camPos;
                }
                
                visible = true;
                
                with (o45_as_BlockShiftHorz)
                    event_perform(ev_alarm, 1);
                
                with (o45_as_BlockShiftVert)
                    event_perform(ev_alarm, 1);
                
                with (instance_create(x, y - 16, o45_Alert))
                    sprite_index = s45_OwlMedal;
            }
            else if (!dead)
            {
                xstart = xstart_original;
                ystart = ystart_original;
                dead = true;
                blink = 999;
                alarm[10] = 120;
                alarm[11] = 1;
                invincibility = 999;
            }
            else if ((recoveries + o45__Game.recoveriesExtra) <= 0 && o45__Game.buttonDelay == 0)
            {
                if (instance_exists(o45_as_ElevatorRoom))
                {
                    with (o45__EnemyMoveable)
                        instance_destroy();
                }
                
                scr45_MissionFail();
            }
        }
    }
    else
    {
        vspd = approach(vspd, S_MAX_V, S_GRAVITY);
        sprite_index = s45_pAsimovHit;
    }
    
    exit;
}
else if (on_ground && hp > 0)
{
    if (place_meeting((x div 16) * 16, ((y div 16) * 16) + 16, obj_floor) || (place_meeting((x div 16) * 16, ((y div 16) * 16) + 16, obj_jumpthru) && !place_meeting(x, y, obj_jumpthru)))
    {
        var _okay = true;
        
        with (o45_as_BlockShiftHorz)
        {
            if (place_meeting(xstart, ystart, other.id))
                _okay = false;
        }
        
        with (o45_as_BlockShiftVert)
        {
            if (place_meeting(xstart, ystart, other.id))
                _okay = false;
        }
        
        if (room == rm45_CyberOwls2 && o45__Game.currLevel == 3 && o45__pAsimov.x < 1536 && o45__pAsimov.y > respawn_y)
            _okay = false;
        
        if (_okay)
        {
            if (!place_meeting((x div 16) * 16, y, obj_floor) && !place_meeting((x div 16) * 16, y, obj_jumpthru))
                respawn_x = (x div 16) * 16;
            else if (!place_meeting(((x div 16) * 16) + 8, y, obj_floor) && !place_meeting(((x div 16) * 16) + 8, y, obj_jumpthru))
                respawn_x = ((x div 16) * 16) + 8;
            
            respawn_y = y;
            respawn_camPos = o45__Game.camTrack;
        }
    }
}

if (state == 1)
{
    sprite_index = s45_pAsimovCrouching;
    hspd = 0;
    
    if (moveCount > 2 && !fire2)
        moveCount = 2;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
        exit;
    }
    else
    {
        state = 0;
        
        if (holdLeft || holdRight)
        {
            vspd = S_JUMPF_SPEED;
            hspd *= JUMPF_HBOOST;
            state = STATE_JUMPF;
            
            if (holdLeft)
                jumpLeft = true;
            else
                jumpLeft = false;
        }
        else
        {
            vspd = S_JUMP_SPEED;
            state = STATE_JUMP;
        }
    }
}

var fric, accel;

if (on_ground)
{
    accel = S_RUN_ACCEL;
    fric = S_RUN_FRIC;
    max_hspd = S_MAX_H;
}
else
{
    accel = S_AIR_ACCEL;
    fric = S_AIR_FRIC;
    max_hspd = S_MAX_H_AIR;
}

scrGetInput(0);

if (sprite_index == s45_pAsimovPunch || sprite_index == s45_pAsimovHook || sprite_index == s45_pAsimovKickStand)
{
    if (image_index > 1.2)
        image_speed = 0.05;
}

if (sprite_index == s45_pAsimovPunch || sprite_index == s45_pAsimovHook || sprite_index == s45_pAsimovKickStand || sprite_index == s45_pAsimovStanding)
{
    hspd = 0;
}
else if (holdRight)
{
    if (hspd < 0)
        hspd = approach(hspd, 0, fric);
    
    if (crouching || sprite_index == s45_pAsimovCrouching)
        hspd = 0;
    else if (state == STATE_JUMPF && jumpLeft)
        hspd = approach(hspd, max_hspd / 2, accel);
    else
        hspd = approach(hspd, max_hspd, accel);
    
    if (on_ground && !attacking)
        faceLeft = false;
}
else if (holdLeft)
{
    if (hspd > 0)
        hspd = approach(hspd, 0, fric);
    
    if (crouching || sprite_index == s45_pAsimovCrouching)
        hspd = 0;
    else if (state == STATE_JUMPF && !jumpLeft)
        hspd = approach(hspd, -max_hspd / 1.5, accel);
    else
        hspd = approach(hspd, -max_hspd, accel);
    
    if (on_ground && !attacking)
        faceLeft = true;
    
    if (crouching)
        hspd = 0;
}
else if (!invincibility)
{
    hspd = approach(hspd, 0, fric);
}
else
{
    hspd = approach(hspd, 0, fric * 0.2);
}

var _uninterruptable = sprite_index == s45_pAsimovPunch || sprite_index == s45_pAsimovPunchCrouch || sprite_index == s45_pAsimovOwlPunch;

if (!_uninterruptable)
{
    if (holdDown && !carry)
    {
        if (on_ground && !crouching)
        {
            image_speed = 0.25;
            sprite_index = s45_pAsimovCrouching;
            hspd = 0;
            mask_index = s45_pAsimovCrouching;
        }
    }
    else if (sprite_index == s45_pAsimovCrouching)
    {
        image_speed = 0.25;
        sprite_index = s45_pAsimovStanding;
        crouching = false;
    }
}

if (!holdDown)
{
    crouching = false;
    mask_index = s45_pAsimovStand;
}

if (on_ground)
{
    if (state == STATE_JUMP || state == STATE_JUMPF)
        state = 0;
    
    if (sprite_index == s45_pAsimovKickJump)
    {
        sprite_index = s45_pAsimovCrouching;
        image_index = 1;
        image_speed = 0.3;
        hspd = 0;
    }
    
    if (fire2pressed && !_uninterruptable)
    {
        if ((crouching || sprite_index == s45_pAsimovCrouching) && instance_place(x, y + 1, obj_jumpthru) && !instance_place(x, y + 1, obj_floor))
        {
            state = STATE_JUMP;
            on_ground = false;
            y += 4;
        }
        else if (!carry)
        {
            if (holdLeft || holdRight)
            {
                vspd = S_JUMPF_SPEED;
                hspd *= JUMPF_HBOOST;
                state = STATE_JUMPF;
                
                if (holdLeft)
                    jumpLeft = true;
                else
                    jumpLeft = false;
            }
            else
            {
                vspd = S_JUMP_SPEED;
                state = STATE_JUMP;
            }
        }
    }
    
    airStop = false;
}
else
{
    if (fire2pressed)
    {
        if (type == 2)
        {
            if (holdLeft || holdRight)
            {
                vspd = S_JUMPF_SPEED;
                hspd *= JUMPF_HBOOST;
                state = STATE_JUMPF;
                
                if (holdLeft)
                    jumpLeft = true;
                else
                    jumpLeft = false;
            }
            else
            {
                vspd = S_JUMP_SPEED;
                state = STATE_JUMP;
            }
        }
    }
    
    vspd = approach(vspd, S_MAX_V, S_GRAVITY);
}

if (fire1pressed && comboCount < 20)
{
    if (sprite_index == s45_pAsimovOwlPunch)
    {
    }
    else if (carry)
    {
        with (o45__Game)
            scrSfx(soundOctavioThrow, 40);
        
        if ((crouching || sprite_index == s45_pAsimovCrouching) && sprite_index != s45_pAsimovPunchCrouch)
        {
            attackIndex++;
            sprite_index = s45_pAsimovPunchCrouch;
            image_index = 0;
            image_speed = 0.2;
            crouching = true;
        }
        else if (sprite_index != s45_pAsimovCrouching && sprite_index != s45_pAsimovPunchCrouch)
        {
            attackIndex++;
            sprite_index = s45_pAsimovPunch;
            image_index = 1 + image_speed;
        }
        
        var obj = instance_create(x, y - 24, o45__PlayerBarrel);
        
        if (faceLeft)
            obj.hspeed = -6;
        else
            obj.hspeed = 6;
        
        obj.vspeed = -0.6;
        carry = false;
        combo = 0;
    }
    else if (on_ground)
    {
        if ((crouching || sprite_index == s45_pAsimovCrouching) && sprite_index != s45_pAsimovPunchCrouch)
        {
            var _barrel = collision_rectangle(x - (faceLeft ? 32 : 16), y, x + (faceLeft ? 16 : 32), y + 16, o45_aBarrel, false, false);
            
            if (verify(_barrel))
            {
                with (o45__Game)
                    scrSfx(soundOctavioLift, 40);
                
                carry = true;
                sprite_index = s45_pAsimovStandC;
                instance_deactivate_object(_barrel);
            }
            else
            {
                with (o45__Game)
                    scrSfx(soundOctavioLowKick, 40);
                
                attackIndex++;
                sprite_index = s45_pAsimovPunchCrouch;
                image_index = 0;
                image_speed = 0.2;
                crouching = true;
                combo = 0;
            }
        }
        else if (sprite_index != s45_pAsimovCrouching && sprite_index != s45_pAsimovPunchCrouch)
        {
            image_speed = 0.2;
            
            if (combo == 0)
            {
                with (o45__Game)
                    scrSfx(soundOctavioPunch, 40);
                
                attackIndex++;
                sprite_index = s45_pAsimovPunch;
                image_index = 0;
                comboCount = 30;
                combo++;
            }
            else if (combo == 1)
            {
                with (o45__Game)
                    scrSfx(soundOctavioPunch, 40);
                
                attackIndex++;
                sprite_index = s45_pAsimovHook;
                image_index = 0;
                comboCount = 30;
                combo++;
            }
            else if (combo == 2)
            {
                with (o45__Game)
                    scrSfx(soundOctavioKick, 40);
                
                attackIndex++;
                sprite_index = s45_pAsimovKickStand;
                image_index = 0;
                comboCount = 30;
                combo = 0;
            }
        }
    }
    else if (sprite_index != s45_pAsimovKickJump)
    {
        with (o45__Game)
            scrSfx(soundOctavioPunch, 40);
        
        attackIndex++;
        sprite_index = s45_pAsimovKickJump;
        image_index = 0;
        image_speed = 0;
    }
}
else if (fire1)
{
    if (chargeCount < chargeCountMax && !carry)
    {
        chargeCount += 1;
        
        if (chargeCount == (chargeCountMax - 1))
            alarm[11] = 1;
    }
}
else if (chargeCount == chargeCountMax)
{
    vspd = 0;
    sprite_index = s45_pAsimovOwlPunch;
    image_index = 0;
    image_speed = 0.1;
    chargeCount = 0;
}
else if (chargeCount > 0)
{
    chargeCount -= 1;
}

if (reloadCount > 0)
    reloadCount -= 1;

if (comboCount > 0)
    comboCount -= 1;
else
    combo = 0;

if (sprite_index == s45_pAsimovPunch || sprite_index == s45_pAsimovHook || sprite_index == s45_pAsimovKickStand || sprite_index == s45_pAsimovKickJump || sprite_index == s45_pAsimovPunchJump || sprite_index == s45_pAsimovOwlPunch || sprite_index == s45_pAsimovPunchCrouch)
    attacking = true;
else
    attacking = false;

if (image_index >= (image_number - (image_speed * 2)))
    attacking = false;

if (on_ground)
{
    if (sprite_index != s45_pAsimovPunch && sprite_index != s45_pAsimovHook && sprite_index != s45_pAsimovKickStand && sprite_index != s45_pAsimovPunchCrouch && sprite_index != s45_pAsimovCrouching && sprite_index != s45_pAsimovOwlPunch && sprite_index != s45_pAsimovStanding)
    {
        if (hspd != 0)
        {
            image_speed = 0.2;
            sprite_index = s45_pAsimovWalk;
        }
        else
        {
            image_speed = 0.2;
            sprite_index = s45_pAsimovStand;
        }
    }
}
else if (sprite_index != s45_pAsimovKickJump && sprite_index != s45_pAsimovOwlPunch)
{
    image_speed = 0.2;
    sprite_index = s45_pAsimovJump;
}

if (sprite_index == s45_pAsimovOwlPunch)
{
    if ((image_index - image_speed) < 1 && image_index >= 1)
    {
        with (o45__Game)
            scrSfx(soundOctavioFirePunch, 50, false, false);
        
        image_speed = 0.05;
        var obj = instance_create(x + (lerp(1, -1, faceLeft) * 48), y - 6, o45_pAsimovDouken);
        obj.image_xscale = lerp(1, -1, faceLeft);
        obj.image_speed = 0.5;
        obj.attackIndex = attackIndex;
        attackIndex += 100;
    }
    else if (image_index > 1 && image_index < 1.5)
    {
        hspd = lerp(lerp(1, -1, faceLeft) * 4, 0, min(image_index - 1, 1));
    }
    
    vspd = 0;
}

xview = camera_get_view_x(view_get_camera(0));
yview = camera_get_view_y(view_get_camera(0));
x = clamp(x, xview + 16, (xview + wview) - 16);

if (carry && sprite_index == s45_pAsimovStand)
    sprite_index = s45_pAsimovStandC;
else if (carry && sprite_index == s45_pAsimovWalk)
    sprite_index = s45_pAsimovWalkC;
