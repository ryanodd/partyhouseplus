function scr41_CutSceneEvent(arg0)
{
    var eventCode = arg0;
    
    if (eventCode == 1)
    {
        blackScreen = false;
    }
    else if (eventCode == 2)
    {
        if (stateTimer == 1)
        {
            with (o41_Max)
                crouching = true;
        }
        
        if (stateTimer == 100)
        {
            with (o41_Max)
            {
                shrinking = true;
                crouching = false;
            }
        }
        
        if (stateTimer == 170)
        {
            with (o41_Max)
                instance_destroy();
            
            scrSfx(soundSizeChange, 70);
        }
        
        if (stateTimer == 230)
            return true;
    }
    else if (eventCode == 3)
    {
        if (stateTimer == 56)
        {
            muteBGM();
            scrSfx(soundMaxEmote, 80);
            instance_create(720, 48, o41_MaxTiedUp);
            
            with (o41_Max)
                instance_destroy();
            
            if (global.mmObj.on && global.mmObj.type == o41_Max)
                scr41_ObjectClear(global.mmObj);
            
            if (global.mmStoreObj[0].on && global.mmStoreObj[0].type == o41_Max)
                scr41_ObjectClear(global.mmStoreObj[0]);
            
            if (global.mmStoreObj[1].on && global.mmStoreObj[1].type == o41_Max)
                scr41_ObjectClear(global.mmStoreObj[1]);
        }
        
        if (stateTimer == 112)
            return true;
    }
    else if (eventCode == 4)
    {
        with (o41_Max)
        {
            disableMovement = false;
            TURN_AT_EDGE = false;
            mode = PATROL;
            faceDirection = LEFT;
        }
        
        return true;
    }
    else if (eventCode == 5)
    {
        if (stateTimer == 1)
        {
            scrSfx(soundMaxEmote, 50);
            var maxObj = instance_create(248, 147, o41_Max);
            
            with (maxObj)
            {
                faceDirection = LEFT;
                mode = maxObj.STOP;
                deltaX = -0.8;
                deltaY = -2;
            }
        }
        
        if (stateTimer >= 75)
            return true;
    }
    else if (eventCode == 6)
    {
        if (stateTimer == 1)
        {
            blackScreen = true;
            clockHour += 2;
            clockMin += 4;
            
            with (o41_Max)
            {
                deltaX = 0;
                mode = STOP;
                aX = 232;
                aY = 147;
                faceDirection = LEFT;
            }
        }
    }
    else if (eventCode == 7)
    {
        if (stateTimer == 1)
        {
            scrSfx(soundDoorClose, 50);
            
            with (o41_Babysitter)
                instance_destroy();
            
            with (o41_Door)
                image_index = 0;
            
            with (o41_Max)
            {
                deltaX = 0;
                mode = STOP;
            }
        }
        
        if (stateTimer >= 30)
            return true;
    }
    else if (eventCode == 8)
    {
        if (stateTimer == 1)
        {
            with (o41_Mini)
                angry = true;
        }
        
        if (stateTimer >= 50)
        {
            with (o41_Mini)
                angry = false;
            
            return true;
        }
    }
    else if (eventCode == 9)
    {
        if (stateTimer == 1)
        {
            with (o41_Mini)
            {
                fire2pressed = true;
                holdRight = true;
            }
        }
        
        if (stateTimer >= 2 && stateTimer <= 9)
        {
            with (o41_Mini)
            {
                fire2pressed = false;
                holdRight = true;
            }
        }
        
        if (stateTimer == 25)
        {
            with (o41_Mini)
                holdRight = false;
        }
        
        if (stateTimer >= 30)
        {
            with (o41_Mini)
            {
                fire2pressed = false;
                holdRight = false;
                x = 184;
                y = 131;
                aX = 184;
                aY = 131;
                deltaX = 0;
                deltaY = 0;
            }
            
            return true;
        }
    }
    else if (eventCode == 10)
    {
        if (stateTimer == 1)
        {
            with (o41_Mini)
                holdDown = true;
        }
        
        if (stateTimer == 20)
        {
            with (o41_Mini)
            {
                fire1pressed = true;
                holdDown = false;
            }
        }
        
        if (stateTimer == 21)
        {
            with (o41_Mini)
                fire1pressed = false;
        }
        
        if (stateTimer == 50)
        {
            with (o41_Mini)
                fire1pressed = true;
            
            instance_deactivate_object(o41__Platform);
            
            with (o41_Max)
                ignoreThrown = true;
        }
        
        if (stateTimer == 51)
        {
            with (o41_Mini)
                fire1pressed = false;
        }
        
        if (stateTimer >= 200)
        {
            with (o41_Mini)
            {
                fire1pressed = false;
                holdDown = false;
            }
            
            instance_activate_all();
            return true;
        }
    }
    else if (eventCode == 11)
    {
        with (o41_Game)
            futureState = STATE_DOOR_SMALL;
        
        global.mmNPC = -4;
        return true;
    }
    else if (eventCode == 12)
    {
        if (stateTimer == 1)
        {
            muteBGM();
            scrSfx(soundDoorClose, 50);
            
            with (o41_Door)
                image_index = 0;
        }
        
        if (stateTimer >= 64)
        {
            blackScreen = true;
            return true;
        }
    }
    else if (eventCode == 13)
    {
        blackScreen = true;
        
        if (stateTimer == 96 || stateTimer == 116 || stateTimer == 136)
            scrSfx(soundMiniGrow, 80);
        
        if (stateTimer == 156)
            scrSfx(soundSizeChange, 80);
        
        if (stateTimer >= 304)
            return true;
    }
    else if (eventCode == 14)
    {
        futureState = STATE_ENDING;
        return true;
    }
    else if (eventCode == 15)
    {
        if (stateTimer == 1)
        {
            tBgmStart = 0;
            
            with (o41_GearFace)
            {
                instance_create(x, y, o41_GearFaceBoss);
                instance_destroy();
            }
            
            with (o41_Platform16)
                instance_destroy();
            
            with (o41_RoyalGuard)
                depth = 30;
            
            eventTracker[EVENT_FIGHT_GEARFACE] = true;
            var alternate = 0;
            
            for (var i = 0; i < 7; i++)
            {
                var newGear = instance_create(640, 48 + (i * 16), o41_GearWall);
                
                with (newGear)
                {
                    image_speed = 0.1;
                    image_index = alternate;
                }
                
                alternate = !alternate;
            }
        }
        
        if (stateTimer >= 20)
            return true;
    }
    else if (eventCode == 16)
    {
        if (stateTimer == 1)
        {
            muteBGM();
            scrSfx(soundEarthquake, 80);
        }
        
        __view_set(e__VW.Object, 0, -4);
        screenShake = 100;
        screenShakeAmount = 2;
        
        if (stateTimer >= 120)
        {
            maxX = 232;
            maxY = 148;
            maxRoom = rm41_Regular;
            maxDir = RIGHT;
            
            if (!eventTracker[EVENT_DOOR_OPENED])
                global.mmStars += KING_PRICE;
            
            futureState = STATE_GROW;
            global.mmNPC = -4;
            openTheDoor = true;
            eventTracker[EVENT_DOOR_OPENED] = true;
            __view_set(e__VW.Object, 0, o41_Camera);
            screenShakeAmount = 1;
            return true;
        }
    }
    else if (eventCode == 17)
    {
        if (stateTimer == 1)
        {
            muteBGM();
            scrSfx(soundEarthquake, 80);
        }
        
        __view_set(e__VW.Object, 0, -4);
        screenShake = 100;
        screenShakeAmount = 2;
        
        if (stateTimer >= 120)
        {
            futureState = STATE_GROW;
            global.mmNPC = -4;
            cutGavePermission = false;
            eventTracker[EVENT_KNOB_OPEN] = true;
            __view_set(e__VW.Object, 0, o41_Camera);
            screenShakeAmount = 1;
            return true;
        }
    }
    else if (eventCode == 18)
    {
        if (stateTimer == 1)
        {
            scrSfx(soundDoorOpen, 50);
            eventTracker[EVENT_PIG_OPEN] = true;
            
            with (o41_PigDoor)
            {
                image_index = 1;
                instance_create(144, 224, o41_ExitManual);
            }
        }
        
        if (stateTimer >= 20)
            return true;
    }
    else if (eventCode == 19)
    {
        if (stateTimer == 1)
        {
            scrSfx(soundMachineOn, 50);
            
            with (o41_MachineSwitch)
                image_index = 1;
            
            with (o41_MachinePart)
            {
                image_index = scrChoose(0, 1, 2, 3);
                image_speed = scrChoose(0.05, 0.1, 0.2);
            }
        }
        
        if (stateTimer == 120)
        {
            scrSfx(soundMachineProduce, 50);
            
            with (o41_MachineFrame)
            {
                var shiny = instance_create(x + 96, y - 32, o41_StarMicro);
                
                with (shiny)
                {
                    deltaX = 0.7;
                    deltaY = -2;
                }
            }
        }
        
        if (stateTimer >= 150)
            return true;
    }
    else if (eventCode == 20)
    {
        if (stateTimer == 100)
            scrSfx(soundMachineExplodeLoop, 75, true);
        
        if (stateTimer == 300)
            scrSfx(soundMachineExplodeEnd, 75);
        
        if (stateTimer == 100)
        {
            screenShake = 300;
            
            with (global.mmNPC)
                sprite_index = s41_HexanInventorUpset;
        }
        
        if (stateTimer >= 100 && stateTimer <= 300 && (stateTimer % 8) == 0)
        {
            with (o41_MachineFrame)
            {
                var damageX = scrIRandomRange(0, 6);
                var damageY = scrIRandomRange(0, 4);
                scrFX(s41_Explosion, 0.2, x + (damageX * 16), y + (damageY * 16));
                
                with (o41_MachinePart)
                {
                    if (instance_place(x, y, oFxDummy))
                        image_speed = 0;
                }
            }
        }
        
        if (stateTimer > 300 && (stateTimer % 8) == 0)
        {
            with (o41_MachineFrame)
            {
                image_index = 1;
                
                for (var i = 0; i < 7; i++)
                {
                    for (j = 0; j < 5; j++)
                    {
                        var explode = scrFX(s41_Explosion, 0.2, x + (i * 16), y + (j * 16));
                        
                        with (explode)
                            depth = 35;
                    }
                }
                
                if (other.stateTimer == 360)
                    instance_create(x + 64, y + 32, o41_Gear);
            }
            
            with (o41_MachinePart)
            {
                if (scrIRandomRange(1, 15) == 1)
                    gravityOn = true;
            }
        }
        
        if (stateTimer >= 402)
        {
            with (o41_MachinePart)
                image_speed = 0;
            
            return true;
        }
    }
    else if (eventCode == 21)
    {
        if (stateTimer == 1)
        {
            eventTracker[EVENT_FETCHED_FIRST_DUST] = true;
            
            with (o41_DustBunny3b)
            {
                instance_create(x, y, o41_DustBunny3c);
                instance_destroy();
            }
            
            return true;
        }
    }
    else if (eventCode == 22)
    {
        if (stateTimer == 1)
        {
            muteBGM();
            scrSfx(soundDustBunnyCreate1, 80);
        }
        
        if ((stateTimer % 8) == 0)
        {
            var fx = scrFX(sFX_StarRotate, 0.1, 256, 128);
            
            with (fx)
            {
                speed = 0.5;
                direction = scrIRandomRange(0, 7) * 45;
            }
        }
        
        if (stateTimer == 120)
        {
            scrSfx(soundDustBunnyCreate2, 80);
            tBgmStart = tBgmStartDefault;
            
            for (var i = 0; i < 360; i += 45)
            {
                var fx = scrFX(sFX_StarRotate, 0.1, 256, 128);
                
                with (fx)
                {
                    speed = 0.5;
                    direction = i;
                }
            }
            
            instance_create(256, 128, o41_DustBunny6);
            eventTracker[EVENT_CREATED_NEW_DUST_BUNNY] = true;
            return true;
        }
    }
    else if (eventCode == 23)
    {
        eventTracker[EVENT_MET_MOUSE_MAGE] = true;
        scr41_ReconcileEvents();
        return true;
    }
    else if (eventCode == 24)
    {
        muteBGM();
        
        with (o41_CentralComputer)
        {
            instance_create(x, y, o41_GearFaceMachineDeathFX);
            instance_destroy();
        }
        
        with (o41_Mini)
        {
        }
        
        return true;
    }
    else if (eventCode == 25)
    {
        if (stateTimer == 1)
        {
            muteBGM();
            scrSfx(soundEarthquake, 80);
        }
        
        if (stateTimer == 1)
            screenShake = 100;
        
        if (stateTimer >= 120)
        {
            futureState = STATE_GROW;
            lampOn = !lampOn;
            global.mmNPC = -4;
            return true;
        }
    }
    else if (eventCode == 26)
    {
        if (stateTimer == 1)
        {
            muteBGM();
            scrSfx(soundEarthquake, 80);
        }
        
        if (stateTimer <= 216)
        {
            __view_set(e__VW.Object, 0, -4);
            screenShake = 100;
            screenShakeAmount = 2;
        }
        
        if (stateTimer == 120)
            scrTransition(0, 96, 0, -1, false);
        
        if (stateTimer > 120)
        {
            if (scrTransitionDone())
                scrTransition(-1, 9999, 0, -1, false);
        }
        
        if (stateTimer == 240)
            scrSfx(soundTimeReversed, 80);
        
        var mirrorX, mirrorY;
        
        if (stateTimer >= 240)
        {
            mirrorX = camera_get_view_x(view_get_camera(0)) + 184;
            mirrorY = camera_get_view_y(view_get_camera(0)) + 152;
            
            if ((stateTimer % 6) == 0 && stateTimer < 400)
            {
                repeat (2)
                {
                    var shinyAngle = scrIRandomRange(0, 359);
                    var shinyX = mirrorX + (120 * dcos(shinyAngle));
                    var shinyY = mirrorY - (120 * dsin(shinyAngle));
                    var shiny = instance_create(shinyX - 8, shinyY - 8, o41_Shiny);
                    
                    with (shiny)
                    {
                        direction = point_direction(shinyX, shinyY, mirrorX, mirrorY);
                        speed = 4;
                        sprite_index = scrChoose(s41_Star, s41_StarMicro);
                    }
                }
            }
            
            with (o41_Shiny)
            {
                if (abs((x + 8) - mirrorX) <= speed && abs(((y + 8) - mirrorY) <= speed))
                    instance_destroy();
            }
        }
        
        if (stateTimer == 400)
        {
            mute(soundTimeReversed);
            scrSfx(soundMirrorRestore, 80);
            
            with (o41_Shiny)
                instance_destroy();
            
            instance_create(mirrorX - 8, mirrorY - 8, o41_MirrorRebuilt);
        }
        
        if (stateTimer == 480)
        {
            for (var i = 0; i < UP_NUM_UPGRADES; i++)
                global.mmUpgrades[i] = false;
            
            futureState = STATE_GROW;
            global.mmNPC = -4;
            timeReversed = true;
            global.mmStars += CHERRY_GOAL;
            __view_set(e__VW.Object, 0, o41_Camera);
            return true;
        }
    }
    else if (eventCode == 27)
    {
        if (stateTimer == 1)
        {
            muteBGM();
            scrSfx(soundFaceHalfMerge, 80);
        }
        
        with (o41_WorseHalf)
            sprite_index = s41_WholeFace;
        
        set_yview(camera_get_view_y(view_get_camera(0)) - 1);
        eventTracker[EVENT_FACE_HALF] = true;
        
        if (stateTimer >= 32)
            return true;
    }
    else if (eventCode == 28)
    {
        if (stateTimer < 144)
        {
            with (o41_WorseHalf)
                deltaY = -1;
        }
        
        if (stateTimer == 144)
        {
            with (o41_WorseHalf)
                instance_destroy();
        }
        
        if (stateTimer == 144)
        {
            scrSfx(soundRainShinies, 80);
            tBgmStart = tBgmStartDefault;
        }
        
        if (stateTimer > 144)
        {
            if ((stateTimer % 12) == 0)
                instance_create(560 + scrIRandomRange(-160, 152), -32, o41_StarMicro);
        }
        
        if (stateTimer == 384)
            return true;
    }
    else if (eventCode == 29)
    {
        with (o41_SadSpider)
            sprite_index = s41_HappierSpider;
        
        eventTracker[EVENT_SAD_SPIDER] = true;
        return true;
    }
    else if (eventCode == 30)
    {
        scr41_ObjectClear(global.mmObj);
        return true;
    }
    else if (eventCode == 31)
    {
        if (stateTimer >= 40)
        {
            futureState = STATE_GROW;
            global.mmNPC = -4;
            return true;
        }
    }
    else if (eventCode == 32)
    {
        if (stateTimer == 1)
        {
            muteBGM();
            tBgmStart = tBgmStartDefault;
            scrSfx(soundBecomeEnlightened, 80);
        }
        
        if (stateTimer >= 1 && stateTimer <= 120)
        {
            if ((stateTimer % 4) == 0)
                scrFX(s41_Sparkle, 0.1, scrIRandomRange(928, 1008), scrIRandomRange(192, 240));
        }
        
        if (stateTimer == 120)
            return true;
    }
    else if (eventCode == 33)
    {
        if (stateTimer == 1)
        {
            muteBGM();
            tBgmStart = tBgmStartDefault;
            scrSfx(soundGreatOneWake, 80);
        }
        
        if (stateTimer >= 1 && stateTimer <= 64)
        {
            if ((stateTimer % 4) == 0)
                scrFX(s41_Sparkle, 0.1, scrIRandomRange(816, 864), scrIRandomRange(192, 272));
            
            set_yview(camera_get_view_y(view_get_camera(0)) - 1);
        }
        
        if (stateTimer >= 64)
            return true;
    }
    else if (eventCode == 34)
    {
        if (stateTimer == 1)
        {
            muteBGM();
            tBgmStart = tBgmStartDefault;
            scrSfx(soundGreatOneWake, 80);
            instance_create(576, 224, o41_GreatOne);
        }
        
        with (o41_Camera)
            disableCamera = true;
        
        eventTracker[EVENT_GREAT_ONE] = true;
        
        with (o41_Camera)
        {
            y--;
            aY = y;
        }
        
        with (o41_GreatOne)
            visible = !visible;
        
        if (stateTimer >= 80)
            return true;
    }
    else if (eventCode == 35)
    {
        if (stateTimer < 120)
        {
            with (o41_GreatOne)
                deltaY = -1;
        }
        
        if (stateTimer == 120)
        {
            scrSfx(soundRainShinies, 80);
            
            with (o41_GreatOne)
                instance_destroy();
        }
        
        if (stateTimer > 120)
        {
            if ((stateTimer % 16) == 0)
                instance_create(560 + scrIRandomRange(-240, 232), -32, o41_StarSmall);
        }
        
        if (stateTimer == 280)
        {
            with (o41_Camera)
                disableCamera = false;
            
            return true;
        }
    }
    else if (eventCode == 36)
    {
        if (stateTimer == 1)
            scrBGM(bgm41_storeroom);
        
        blackScreen = false;
    }
    
    return false;
}

enum e__VW
{
    XView,
    YView,
    WView,
    HView,
    Angle,
    HBorder,
    VBorder,
    HSpeed,
    VSpeed,
    Object,
    Visible,
    XPort,
    YPort,
    WPort,
    HPort,
    Camera,
    SurfaceID
}
