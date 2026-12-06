if (instance_exists(oTextBox) || o15_Game.state == -2 || o15_Game.state == 4)
    exit;

if (!instance_exists(oGame))
    exit;

if (o15_Game.state == 1)
{
    hspd = 0;
    vspd = 0;
    image_speed = 0.2;
    sprite_index = s15_Player1Walk;
    
    if (tStep == 0)
    {
        if (floor(image_index) == 1)
            tStep = 1;
    }
    
    if (tStep == 2)
    {
        if (floor(image_index) != 1)
            tStep = 0;
    }
    
    obj = instance_nearest(x, y, o15_EndDoor);
    
    if (instance_exists(obj))
    {
        if (x < (obj.x + 32))
        {
            x += 1;
            faceLeft = false;
            
            if (tStep == 1)
            {
                tStep = 2;
                scrSfx(sfx_step00, 50);
            }
        }
        else if (x > (obj.x + 32))
        {
            x -= 1;
            faceLeft = true;
            
            if (tStep == 1)
            {
                tStep = 2;
                scrSfx(sfx_step00, 50);
            }
        }
        else if (o15_Game.level == 3)
        {
            scrBGM(bgm00_alpha_stingWin, false);
            
            if (o15_Game.key1 && o15_Game.key2 && o15_Game.key3)
                sprite_index = s15_Player1Stand;
            
            if (o15_Game.key1 && o15_Game.key2 && o15_Game.key3)
                scrDrawTextBoxSplit(scrString("unlocked_final_level"));
            else
                scrDrawTextBoxSplit(scrString("reached_the_end"));
            
            with (oTextBox)
            {
                height = 48;
                fontType = 1;
                alignCenter = true;
            }
            
            o15_Game.state = 2;
        }
        else if (o15_Game.level == 4)
        {
            scrBGM(bgm00_alpha_stingWin, false);
            sprite_index = s15_Player1Stand;
            scrDrawTextBoxSplit(scrString("you_did_it"));
            
            with (oTextBox)
            {
                height = 48;
                fontType = 1;
                alignCenter = true;
            }
            
            o15_Game.state = 2;
        }
        else
        {
            scrBGM(bgm00_alpha_stingWin, false);
            sprite_index = s15_Player1Stand;
            scrDrawTextBoxSplit(scrString("level_complete"));
            
            with (oTextBox)
            {
                height = 48;
                fontType = 1;
                alignCenter = true;
            }
            
            o15_Game.state = 2;
        }
    }
    
    exit;
}
else if (o15_Game.state == 2)
{
    if (!oGame.fadeOut && !instance_exists(oTextBox))
    {
        scrSfx(sfx_transition00, 80);
        oGame.fadeOut = true;
        
        if (o15_Game.level == 3 && (!o15_Game.key1 || !o15_Game.key2 || !o15_Game.key3))
        {
            scrBGM(bgm00_alpha_end);
            
            with (o15_SpikeRoller)
                instance_destroy();
            
            with (oEnemy)
                instance_destroy();
            
            x = 0;
            y = 0;
            visible = false;
            o15_Game.state = 10;
            o15_Game.substate = 0;
            o15_Game.ending = 0;
            
            with (o15_EndingBG)
                sprite_index = s15_EndingBG2;
            
            scrWin(1);
            scrSaveGame(0);
        }
        else if (o15_Game.level == 4)
        {
            scrBGM(bgm00_alpha_end);
            
            with (o15_SpikeRoller)
                instance_destroy();
            
            with (oEnemy)
                instance_destroy();
            
            x = 0;
            y = 0;
            visible = false;
            o15_Game.state = 10;
            o15_Game.substate = 0;
            o15_Game.ending = 1;
            scrWin(2);
            scrSaveGame(0);
        }
        else
        {
            o15_Game.state = 3;
        }
    }
    
    exit;
}
else if (o15_Game.state == 3)
{
    if (oGame.fadeIn)
    {
        scrBGM(bgm15_shop);
        o15_Game.state = 4;
        o15_Game.substate = 0;
        set_view(768, 0);
    }
    
    exit;
}
else if (o15_Game.state == 5)
{
    if (oGame.fadeIn)
    {
        if (o15_Game.level == 1)
            scrBGM(bgm15_stage02);
        else if (o15_Game.level == 2)
            scrBGM(bgm15_stage03);
        else if (o15_Game.level == 3)
            scrBGM(bgm15_stage04);
        
        o15_Game.state = 0;
        x = 416 + (384 * (o15_Game.level - 1)) + 8;
        y = o15_Game.LEVEL_HEIGHT + 8;
        
        with (o15_SpikeRoller)
        {
            x = 416 + (384 * (o15_Game.level - 1));
            y = o15_Game.LEVEL_HEIGHT + 40;
        }
        
        set_view(384 * o15_Game.level, room_height - 216);
        scrActivateRegion(384 * o15_Game.level, 0, 384, room_height, true);
        scrDeactivateRegion(0, 0, 383 * o15_Game.level, room_height, true, true);
        
        with (o15__Platform)
            visible = true;
        
        with (o15__JumpThru)
            visible = true;
        
        o15_Game.level += 1;
        
        if (o15_Game.level == 3)
            o15_Game.alarm[1] = 240;
        else
            o15_Game.alarm[1] = -1;
        
        createdBoss = false;
    }
    
    exit;
}
else if (o15_Game.state == 10)
{
    exit;
}
else if (o15_Game.state == 100)
{
    exit;
}

if (dead)
{
    sprite_index = s15_Player1Dead;
    hspd = 0;
    vspd = 0;
    exit;
}

if (!createdBoss && o15_Game.level == 1 && y < 3824)
{
    instance_create(camera_get_view_x(view_get_camera(0)) + rand(64, 320), camera_get_view_y(view_get_camera(0)) - 16, o15_Cavian);
    createdBoss = true;
}
else if (!createdBoss && o15_Game.level == 2 && y < 3824 && o15_Game.key1)
{
    instance_create(camera_get_view_x(view_get_camera(0)) + rand(64, 320), camera_get_view_y(view_get_camera(0)) - 16, o15_Cavian);
    createdBoss = true;
}
else if (!createdBoss && o15_Game.level == 3 && y < 3824 && o15_Game.key1 && o15_Game.key2)
{
    instance_create(camera_get_view_x(view_get_camera(0)) + rand(64, 320), camera_get_view_y(view_get_camera(0)) - 16, o15_Cavian);
    createdBoss = true;
}
else if (!createdBoss && o15_Game.level == 4 && y < 3600)
{
    instance_create(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) - 16, o15_DemonBody);
    createdBoss = true;
}

threshY = 96;

if (y < (camera_get_view_y(view_get_camera(0)) + threshY))
{
    if (o15_Game.level == 4 && camera_get_view_y(view_get_camera(0)) <= 1397 && instance_exists(o15_DemonBody))
    {
    }
    else
    {
        set_yview(y - threshY);
        
        if (camera_get_view_y(view_get_camera(0)) < o15_Game.borderY)
            set_yview(o15_Game.borderY);
        
        with (o15_SpikeRoller)
        {
            if (o15_Game.level == 3 && sprite_index == s15_SpikeRoller)
            {
                with (o15_Squid)
                {
                    if (state == 1)
                    {
                        sprite_index = s15_SquidHurt;
                        trueHP -= 1;
                    }
                }
            }
            
            sprite_index = s15_SpikeRollerRoll;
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

if (stunned)
{
    if (stunCount > 0)
        stunCount -= 1;
    else
        stunned = false;
    
    vspd = approach(vspd, S_MAX_V, S_GRAVITY);
    exit;
}

if (highJumpCount > 0)
{
    highJumpCount -= 1;
    vspd = approach(vspd, 0, 0.2);
}
else if (vspd >= 0)
{
    with (o15_HighJumpBlast)
        instance_destroy();
}

if (o15_Game.state != 3 && o15_Game.state != 4)
    scrGetInput(0);

var currPos = (o15_Game.LEVEL_HEIGHT - y) + (10000 * (o15_Game.level - 1));

if (currPos > o15_Game.currHighPoint)
    o15_Game.currHighPoint = currPos;

var currFloor = floor((0.0078125 * (o15_Game.LEVEL_HEIGHT - y)) + -0.1875) + (30 * (o15_Game.level - 1));

if (currFloor > o15_Game.currHighFloor)
    o15_Game.currHighFloor = currFloor;

if (holdRight)
{
    if (hspd < 0)
        hspd = approach(hspd, 0, fric);
    
    if (state == STATE_JUMPF && jumpLeft)
        hspd = approach(hspd, max_hspd / 2, accel);
    else
        hspd = approach(hspd, max_hspd, accel);
    
    if (hspd > 0)
    {
    }
    
    faceLeft = false;
    
    if (on_ground || jetpackEnabled)
        faceLeft = false;
    else if (state == STATE_JUMPF && airStop)
        hspd = 0;
}
else if (holdLeft)
{
    if (hspd > 0)
        hspd = approach(hspd, 0, fric);
    
    if (state == STATE_JUMPF && !jumpLeft)
        hspd = approach(hspd, -max_hspd / 1.5, accel);
    else
        hspd = approach(hspd, -max_hspd, accel);
    
    if (hspd < 0)
    {
    }
    
    faceLeft = true;
    
    if (on_ground || jetpackEnabled)
        faceLeft = true;
    else if (airStop)
        hspd = 0;
}
else
{
    hspd = approach(hspd, 0, fric);
    crouching = false;
}

if (holdUp)
{
}
else if (holdDown)
{
    if (on_ground)
    {
        crouching = true;
        hspd = 0;
    }
    else
    {
    }
}
else
{
}

if (on_ground)
{
    if (state == STATE_JUMP || state == STATE_JUMPF)
        state = 0;
    
    doubleJump = 1 + o15_Game.iJump;
    doubleShot = false;
    alarm[0] = -1;
    
    if (vspd >= 0)
    {
        plat = instance_place(x, y + 8, o15__Platform);
        
        if (instance_exists(plat))
        {
            if (plat.stepped == false)
            {
                plat.stepped = true;
                plat.footCount = 24 * o15_Game.iFoot;
            }
        }
        
        plat = instance_place(x, y + 8, o15__JumpThru);
        
        if (instance_exists(plat))
        {
            if (plat.stepped == false)
            {
                plat.stepped = true;
                plat.footCount = 24 * o15_Game.iFoot;
            }
        }
        
        plat = instance_place(x, y + 8, o15_PlatEnd);
        
        if (instance_exists(plat))
        {
            y = plat.y - 8;
            event_user(2);
        }
        
        plat = instance_place(x, y + 8, o15_PlatBounce);
        highJumpMult = 1;
        
        if (fire2)
        {
            if (instance_exists(plat))
            {
                scrSfx(sfx_warp00, 80);
                instance_create(x, y - 12, o15_HighJumpBlast);
                highJumpCount = highJumpCountMax;
                highJumpMult = 4;
                alarm[0] = 1;
            }
            else if (!place_meeting(x, y - 1, obj_floor))
            {
            }
            
            if (holdLeft || holdRight)
            {
                vspd = S_JUMPF_SPEED * highJumpMult;
                hspd *= JUMPF_HBOOST;
                state = STATE_JUMPF;
                
                if (holdLeft)
                    jumpLeft = true;
                else
                    jumpLeft = false;
            }
            else
            {
                vspd = S_JUMP_SPEED * highJumpMult;
                state = STATE_JUMP;
            }
        }
        
        airStop = false;
        varJumpCount = 0;
    }
    
    bonusJumpCount = bonusJumpCountMax;
}
else
{
    if (bonusJumpCount > 0)
        bonusJumpCount -= 1;
    
    if (fire2pressed)
    {
        if (bonusJumpCount > 0 || debugOn)
        {
            vspd = S_JUMP_SPEED;
            state = STATE_JUMP;
        }
        else if (doubleJump > 0)
        {
            if (!fire1)
                scrSfx(sfx_spin00, 45);
            
            if (!instance_place(x, y + 2, obj_floor))
                doubleJump -= 1;
            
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
    
    if (!fire2)
    {
        if (varJumpCount < varJumpThresh)
            varJumpCount += 1;
        else if (vspd < 0 && highJumpCount == 0)
            vspd = 0;
    }
    
    if (highJumpCount == 0)
        vspd = approach(vspd, S_MAX_V, S_GRAVITY);
}

if (fire1pressed)
    activeCount = activeCountMax;

if (activeCount > 0)
{
    if (firingDelay > 0)
    {
        firingDelay -= 1;
    }
    else if (fire1)
    {
        if (!on_ground)
            doubleShot = true;
        
        scrSfx(sfx_shot01, 40);
        
        if (holdUp)
        {
            obj = scrCreateBullet(o15_PlayerShot, x, y - 16, 105, 0, 0, 6 + abs(vspd));
            obj.direction = 90;
            obj.image_angle = obj.direction;
        }
        else if (holdDown)
        {
            obj = scrCreateBullet(o15_PlayerShot, x, y + 16, 105, 0, 0, 6 + hspd);
            obj.direction = 270;
            obj.image_angle = obj.direction;
            obj.image_angle = obj.direction;
        }
        else if (faceLeft)
        {
            obj = scrCreateBullet(o15_PlayerShot, x - 8, y, 105, 0, 0, 6 + abs(hspd));
            obj.direction = 180;
            obj.image_angle = obj.direction;
        }
        else
        {
            obj = scrCreateBullet(o15_PlayerShot, x + 8, y, 75, 0, 0, 6 + hspd);
            obj.direction = 0;
        }
        
        obj.damage = 1 + o15_Game.iGun;
        firingDelay = firingDelayMax;
    }
}
else
{
    firingDelay = 0;
    focusState = 0;
}

if (vspd < 0)
{
    if (instance_place(x, y + vspd, obj_floor))
    {
        if (!instance_place(x - 2, y + vspd, obj_floor))
            x -= 2;
        else if (!instance_place(x + 2, y + vspd, obj_floor))
            x += 2;
    }
}
else if (holdLeft || holdRight)
{
    if (holdLeft)
    {
        if (instance_place(x - hspd, y, obj_floor))
        {
            if (!instance_place(x - hspd, y - 4, obj_floor))
                y -= 4;
            else if (!instance_place(x - hspd, y - 3, obj_floor))
                y -= 3;
            else if (!instance_place(x - hspd, y - 2, obj_floor))
                y -= 2;
            else if (!instance_place(x - hspd, y - 1, obj_floor))
                y -= 1;
        }
    }
    else if (holdRight)
    {
        if (instance_place(x + hspd, y, obj_floor))
        {
            if (!instance_place(x + hspd, y - 4, obj_floor))
                y -= 3;
            else if (!instance_place(x + hspd, y - 3, obj_floor))
                y -= 3;
            else if (!instance_place(x + hspd, y - 2, obj_floor))
                y -= 2;
            else if (!instance_place(x + hspd, y - 1, obj_floor))
                y -= 1;
        }
    }
}

image_speed = 0.5;

if (on_ground)
{
    if (hspd != 0)
    {
        image_speed = 0.2;
        
        if (doubleJump > 0)
            sprite_index = s15_Player1Walk;
        else
            sprite_index = s15_Player2Walk;
    }
    else if (doubleJump > 0)
    {
        sprite_index = s15_Player1Stand;
    }
    else
    {
        sprite_index = s15_Player2Stand;
    }
}
else if (doubleJump == 0 && !doubleShot)
{
    sprite_index = s15_Player2Flip;
}
else if (vspd != 0)
{
    if (vspd < 0)
    {
        if (doubleJump > 0)
            sprite_index = s15_Player1Jump;
        else
            sprite_index = s15_Player2Jump;
    }
    else if (doubleJump > 0)
    {
        sprite_index = s15_Player1Fall;
    }
    else
    {
        sprite_index = s15_Player2Fall;
    }
}
