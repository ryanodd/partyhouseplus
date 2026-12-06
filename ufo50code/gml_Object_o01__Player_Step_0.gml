if (!instance_exists(o01_Game))
    exit;

if (frameSkip)
{
    frameSkip = false;
    exit;
}

if (teleporterInvincibilityCount > 0)
    teleporterInvincibilityCount -= 1;

if (pipeTravel)
{
    visible = false;
    invincible = true;
    exit;
}

if (o01_Game.state == 3)
{
    vspd = 0;
    hspd = 0;
    exit;
}

if (o01_Game.state == 1)
{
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
    
    scrGetInput(o01_Game.currPlayer);
    
    if (doublePrep)
    {
        sprite_index = s01_ScoutPrep;
        vspd = 0;
        hspd = 0;
        
        if (prepCount > 0)
        {
            prepCount -= 1;
            exit;
        }
        else
        {
            doublePrep = false;
            
            if (fire2)
            {
                scrSfx(sfx_jump03, 36);
                var obj = instance_create(x, y, o01_CloudPuff);
                obj.direction = 180;
                obj.speed = 1;
                obj = instance_create(x, y, o01_CloudPuff);
                obj.direction = 0;
                obj.speed = 1;
            }
            
            doubleJump = true;
            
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
        
        if (on_ground || jetpackEnabled)
            faceLeft = false;
        else if (state == STATE_JUMPF && airStop)
            hspd = 0;
        
        if (o01_Game.keys > 0)
        {
            var obj = instance_place(x + 1, y, o01_LockedDoor);
            
            if (instance_exists(obj))
            {
                scrSfx(sfx_chain00, 80);
                instance_create(obj.x, obj.y, o01_OpenDoor);
                
                with (obj)
                    instance_destroy();
                
                o01_Game.keys -= 1;
                o01_Game.doorsUnlocked++;
            }
        }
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
        
        if (on_ground || jetpackEnabled)
            faceLeft = true;
        else if (airStop)
            hspd = 0;
        
        if (o01_Game.keys > 0)
        {
            var obj = instance_place(x - 1, y, o01_LockedDoor);
            
            if (instance_exists(obj))
            {
                instance_create(obj.x, obj.y, o01_OpenDoor);
                
                with (obj)
                    instance_destroy();
                
                o01_Game.keys -= 1;
                o01_Game.doorsUnlocked++;
            }
        }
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
            var obj = instance_place(x, y + 16, o01_PipeVert);
            
            if (instance_exists(obj))
            {
                scrSfxLoop(sfx_generate_loop01, 70);
                pipeTravel = true;
                visible = false;
                invincible = true;
                hspd = 0;
                vspd = 0;
                var obj2 = instance_create(obj.x + 8, obj.y + 8, o01_PlayerPipe);
                obj2.direction = 270;
                exit;
            }
        }
        else
        {
        }
    }
    
    if (on_ground)
    {
        if (nudgeCount > 0)
            nudgeCount -= 1;
        
        if (state == STATE_JUMP || state == STATE_JUMPF)
            state = 0;
        
        jetpackFuel = jetpackFuelMax;
        jetpackEnabled = false;
        doubleJump = false;
        candj = true;
        
        if (vspd >= 0)
        {
            var plat = instance_place(x, y + 8, o01_Button);
            
            if (instance_exists(plat))
            {
                plat.stepped = true;
                plat.checkCount = plat.checkCountMax;
                y = plat.y;
            }
        }
        
        if (fire2pressed)
        {
            scrSfx(sfx_jump00, 5);
            on_ground = false;
            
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
        
        airStop = false;
        varJumpCount = 0;
    }
    else
    {
        nudgeCount = nudgeCountMax;
        
        if (fire2pressed)
        {
            if (type == TYPE_SCOUT && !doubleJump && !attacking)
            {
                scrSfx(sfx_text01, 35);
                doublePrep = true;
                prepCount = 10;
                exit;
            }
        }
        
        if (!fire2)
        {
            jetpackEnabled = false;
            
            if (varJumpCount < varJumpThresh)
                varJumpCount += 1;
            else if (vspd < 0)
                vspd = vspd / 2;
        }
        
        if (!jetpackEnabled)
            vspd = approach(vspd, S_MAX_V, S_GRAVITY);
    }
    
    if (fire1pressed)
    {
        if (reloadCount == 0)
        {
            if (type == TYPE_WARRIOR)
            {
                scrSfx(sfx_slash03, 40);
                
                if (faceLeft)
                {
                    var obj = instance_create(x - 15, y, o01_PlayerHit);
                    obj.faceLeft = true;
                }
                else
                {
                    instance_create(x + 15, y, o01_PlayerHit);
                }
                
                sprite_index = s01_WarriorAttack;
                attacking = true;
            }
            else if (type == TYPE_SCOUT)
            {
                if (ammo > 0)
                {
                    scrSfx(sfx_slash04, 40);
                    ammo -= 1;
                    
                    if (faceLeft)
                    {
                        var obj = scrCreateBullet(o01_Shuriken, x - 8, y, 105, 0, 0, 4);
                        obj.direction = 180;
                    }
                    else
                    {
                        var obj = scrCreateBullet(o01_Shuriken, x + 8, y, 75, 0, 0, 4);
                        obj.direction = 0;
                    }
                    
                    sprite_index = s01_ScoutAttack;
                    attacking = true;
                }
                else
                {
                    scrSfx(sfx_text00, 40);
                }
            }
            else if (type == TYPE_ARCHER)
            {
                if (ammo > 0)
                {
                    scrSfx(sfx_shot06, 40);
                    ammo -= 1;
                    
                    if (faceLeft)
                    {
                        var obj = scrCreateBullet(o01_RifleShot, x - 8, y, 105, 0, 0, 6);
                        obj.direction = 180;
                    }
                    else
                    {
                        var obj = scrCreateBullet(o01_RifleShot, x + 8, y, 75, 0, 0, 6);
                        obj.direction = 0;
                    }
                }
                else
                {
                    scrSfx(sfx_text00, 40);
                }
            }
            else if (type == TYPE_ENGINEER)
            {
                if (ammo > 0)
                {
                    scrSfx(sfx_toss01, 40);
                    ammo -= 1;
                    
                    if (faceLeft)
                    {
                        var obj = scrCreateBullet(o01_ShotWrench, x, y - 8, 105, 0, 0, 3);
                        obj.faceLeft = true;
                    }
                    else
                    {
                        var obj = scrCreateBullet(o01_ShotWrench, x, y - 8, 75, 0, 0, 3);
                        obj.faceLeft = false;
                    }
                    
                    sprite_index = s01_EngineerAttack;
                    attacking = true;
                }
                else
                {
                    scrSfx(sfx_text00, 40);
                }
            }
            
            reloadCount = reloadCountMax;
        }
        
        if (pressUp)
        {
        }
        else if (pressDown && !on_ground)
        {
        }
        else
        {
        }
    }
    else if (fire1)
    {
        if (chargeCount < chargeCountMax)
        {
            if (chargeCount == (chargeCountMax - 1))
            {
                scrSfx(sfx_warn01, 50);
                alarm[11] = 1;
                
                if (type == TYPE_SCOUT)
                {
                    with (o01_Teleporter)
                        instance_destroy();
                }
            }
            
            chargeCount += 1;
        }
    }
    else if (chargeCount == chargeCountMax)
    {
        hp -= 99;
    }
    else
    {
        chargeCount = 0;
    }
    
    if (reloadCount > 0)
        reloadCount -= 1;
    
    if (comboCount > 0)
        comboCount -= 1;
    else
        combo = 0;
    
    if (!attacking)
    {
        image_speed = 0.5;
        
        if (on_ground)
        {
            if (hspd != 0)
            {
                image_speed = 0.2;
                
                if (type == 0)
                    sprite_index = s01_WarriorWalk;
                else if (type == 1)
                    sprite_index = s01_ArcherWalk;
                else if (type == 2)
                    sprite_index = s01_ScoutWalk;
                else if (type == 3)
                    sprite_index = s01_EngineerWalk;
                else if (type == 4)
                    sprite_index = s01_KamikazeWalk;
            }
            else if (type == 0)
            {
                sprite_index = s01_WarriorStand;
            }
            else if (type == 1)
            {
                sprite_index = s01_ArcherStand;
            }
            else if (type == 2)
            {
                sprite_index = s01_ScoutStand;
            }
            else if (type == 3)
            {
                sprite_index = s01_EngineerStand;
            }
            else if (type == 4)
            {
                sprite_index = s01_KamikazeStand;
            }
        }
        else if (type == 0)
        {
            sprite_index = s01_WarriorJump;
        }
        else if (type == 1)
        {
            sprite_index = s01_ArcherJump;
        }
        else if (type == 2)
        {
            sprite_index = s01_ScoutJump;
        }
        else if (type == 3)
        {
            sprite_index = s01_EngineerJump;
        }
        else if (type == 4)
        {
            sprite_index = s01_KamikazeJump;
        }
    }
}
