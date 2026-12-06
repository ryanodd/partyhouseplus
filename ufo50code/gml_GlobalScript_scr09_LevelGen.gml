function scr09_LevelGen()
{
    var _xv = camera_get_view_x(view_get_camera(0));
    var _yv = camera_get_view_y(view_get_camera(0));
    
    if ((killCount > 0 || killCountBig > 0) && !collision_rectangle(_xv, _yv, _xv + 384, _yv + 216, o09__eGrunt, false, true))
    {
        killCountBackup += 1;
        
        if (killCountBackup >= killCountBackupThresh)
        {
            if (sector != 31)
                killCount += 1;
            
            killCountBig += 1;
            killCountBackup = 0;
        }
    }
    
    if (sector == 0)
    {
        if (killCount >= 3)
        {
            areaWidth = screenWidth * 2.5;
            instance_create((_xv + 384) - 48, _yv + 32, o09_GoHand);
            smoothScroll = true;
            killCount = 0;
            genCount = 0;
            sector++;
        }
    }
    else if (sector == 1)
    {
        if (px > (screenWidth * 2))
        {
            areaX = screenWidth;
            areaWidth = screenWidth * 1.5;
        }
        
        if (genCount == 0)
        {
            if (px > (screenWidth * 2))
            {
                obj = instance_create(areaX, 136, o09__eGrunt);
                obj.state = -2;
                obj = instance_create(areaX, 176, o09__eGrunt);
                obj.state = -2;
                genCount = 1;
            }
        }
        else if (genCount == 1 || genCount == 2)
        {
            if (killCount >= 2)
            {
                with (o09_Door)
                {
                    if (!open && x > o09__Game.areaX && x < (o09__Game.areaX + o09__Game.areaWidth))
                    {
                        if (spawnCount == 0)
                        {
                            with (o09__Game)
                                scrSfx(soundDoorOpen, 50);
                        }
                        
                        open = 1;
                        openDraw = 1;
                        spawnCount++;
                        alarm[0] = openTimer;
                        instance_create(x + 24, y + 64, o09_eGruntDoor);
                        o09__Game.genCount += 1;
                    }
                }
            }
        }
        
        if (killCount >= 8)
        {
            areaWidth = (screenWidth * 3) + (screenWidth * 0.5);
            instance_create((_xv + 384) - 48, _yv + 32, o09_GoHand);
            smoothScroll = true;
            killCount = 0;
            genCount = 0;
            sector++;
            scr09_DestroyVisibleEnemies();
        }
    }
    else if (sector == 2)
    {
        if (px > (screenWidth * 4))
        {
            areaX = screenWidth * 3;
            areaWidth = screenWidth * 1.5;
        }
        
        if (genCount == 0)
        {
            if (px > 1024)
            {
                instance_create(1200, 160, o09_eUFO);
                genCount++;
            }
        }
        else if (genCount == 1)
        {
            if (px > (screenWidth * 4))
            {
                obj = instance_create(areaX, 136, o09_eBomber);
                obj.state = -2;
                obj = instance_create(areaX, 176, o09__eGrunt);
                obj.state = -2;
                genCount++;
            }
        }
        else if (genCount == 2 || genCount == 3)
        {
            if (killCount >= 8)
            {
                with (o09_DoorClub)
                {
                    if (!open && x > o09__Game.areaX && x < (o09__Game.areaX + o09__Game.areaWidth))
                    {
                        if (spawnCount == 0)
                        {
                            with (o09__Game)
                                scrSfx(soundDoorOpen, 50);
                        }
                        
                        open = 1;
                        openDraw = 1;
                        spawnCount++;
                        alarm[0] = openTimer;
                        instance_create(x + 24, y + 64, o09_eGruntDoor);
                        o09__Game.genCount += 1;
                    }
                }
            }
        }
        
        if (killCount >= 15)
        {
            with (o09_DoorClub)
            {
                with (o09__Game)
                    scrSfx(soundDoorOpen, 50);
                
                open = 1;
                openDraw = 1;
                canExit = true;
            }
            
            with (o09_DoorBlock)
            {
                if (x > o09__Game.areaX && x < (o09__Game.areaX + o09__Game.areaWidth))
                    instance_destroy();
            }
            
            sector = 3;
            scr09_DestroyVisibleEnemies();
        }
    }
    else if (sector == 3)
    {
        if (scr09_GameFadeIn())
        {
            bgmTrig = false;
            areaX = 1920;
            areaWidth = screenWidth;
            
            with (o09_Fire)
                instance_destroy();
            
            with (oPlayer)
                instance_destroy();
            
            instance_create(1824, 172, o09_PlayerEnter);
            
            if (numPlayers == 2)
            {
                obj = instance_create(1824, 204, o09_PlayerEnter);
                obj.player = 1;
            }
            
            sector = 4;
            genCount = 0;
        }
    }
    else if (sector == 4)
    {
    }
    else if (sector == 5)
    {
    }
    else if (sector == 6)
    {
        if (genCount == 0)
        {
            if (px > 288)
            {
                obj = instance_create(_xv - 32, 640, o09__eGrunt);
                obj.state = -2;
                obj = instance_create(_xv - 96, 656, o09_eCool);
                obj.state = -2;
                obj = instance_create(_xv - 48, 672, o09__eGrunt);
                obj.state = -2;
                genCount += 1;
            }
        }
        else if (genCount == 1)
        {
            if (killCount >= 9 && _xv >= ((areaX + areaWidth) - screenWidth - 16))
            {
                with (o09__Game)
                    scrSfx(soundHelp, 50);
                
                obj = instance_create(_xv + 8, _yv + 84, o09_LookOut);
                obj.sprite_index = s09_Help;
                obj = instance_create(_xv - 48, 676, o09_npcShotty);
                obj.state = -2;
                genCount += 1;
            }
        }
        else if (genCount == 2)
        {
            if (!instance_exists(o09_npcShotty))
            {
                obj = instance_create(_xv - 32, 640, o09__eGrunt);
                obj.state = -2;
                obj = instance_create(_xv - 96, 656, o09_eKnifer);
                obj.state = -2;
                obj = instance_create(_xv - 48, 672, o09__eGrunt);
                obj.state = -2;
                genCount += 1;
                moveCount = 120;
            }
        }
        else if (genCount == 3)
        {
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else
            {
                obj = instance_create(_xv - 32, 640, o09__eGrunt);
                obj.state = -2;
                obj = instance_create(_xv - 96, 656, o09_eKnifer);
                obj.state = -2;
                obj = instance_create(_xv - 48, 672, o09__eGrunt);
                obj.state = -2;
                genCount += 1;
                moveCount = 120;
            }
        }
        else if (genCount == 4)
        {
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else
            {
                obj = instance_create(_xv - 32, 640, o09__eGrunt);
                obj.state = -2;
                obj = instance_create(_xv - 96, 656, o09_eKnifer);
                obj.state = -2;
                obj = instance_create(_xv - 48, 672, o09__eGrunt);
                obj.state = -2;
                genCount += 1;
                moveCount = 120;
            }
        }
        else if (genCount == 5 && killCount >= 18)
        {
            with (o09_DoorSubway)
            {
                with (o09__Game)
                    scrSfx(soundDoorOpen, 50);
                
                open = 1;
                openDraw = 1;
                canExit = true;
            }
            
            with (o09_DoorBlock)
            {
                if (x > o09__Game.areaX && x < (o09__Game.areaX + o09__Game.areaWidth))
                    instance_destroy();
            }
            
            sector = 7;
            scr09_DestroyVisibleEnemies();
        }
    }
    else if (sector == 7)
    {
        if (scr09_GameFadeIn())
        {
            bgmTrig = false;
            areaX = 1152;
            areaWidth = screenWidth + (screenWidth / 2);
            
            with (oPlayer)
                instance_destroy();
            
            instance_create(1056, 628, o09_PlayerEnter);
            
            if (numPlayers == 2)
            {
                obj = instance_create(1056, 660, o09_PlayerEnter);
                obj.player = 1;
            }
            
            sector = 8;
            killCount = 0;
            alarm[0] = 60;
        }
    }
    else if (sector == 8)
    {
        if (killCount >= 5)
        {
            areaWidth = screenWidth * 3;
            instance_create((_xv + 384) - 48, _yv + 32, o09_GoHand);
            smoothScroll = true;
            killCount = 0;
            genCount = 0;
            sector++;
            scr09_DestroyVisibleEnemies();
        }
    }
    else if (sector == 9)
    {
        if (genCount == 0 && px > 1552)
        {
            instance_create(_xv + 384 + 32, 640, o09_eUFO);
            genCount++;
        }
        else if (genCount == 1 && px > 1680)
        {
            obj = instance_create(1680 - screenWidth, 632, o09_eKarate);
            obj.state = -2;
            obj = instance_create(1680 - screenWidth - 24, 640, o09_eKarate);
            obj.state = -2;
            obj = instance_create(1680 - screenWidth - 8, 648, o09_eKarate);
            obj.state = -2;
            genCount = 2;
        }
        else if (genCount == 2 && px > (areaX + (screenWidth * 2)))
        {
            areaX += screenWidth;
            areaWidth = screenWidth * 2;
            genCount = 3;
        }
        
        if (killCount >= 10)
        {
            if (alarm[1] == -1)
                alarm[1] = 120;
        }
    }
    else if (sector == 10)
    {
        if (scr09_GameFadeIn())
        {
            bgmTrig = false;
            areaX = 2688;
            areaY = 544;
            areaWidth = screenWidth * 2;
            
            with (oPlayer)
                instance_destroy();
            
            instance_create(2608, 708, o09_PlayerEnter);
            
            if (numPlayers == 2)
            {
                obj = instance_create(2608, 740, o09_PlayerEnter);
                obj.player = 1;
            }
            
            sector = 11;
            killCount = 0;
        }
    }
    else if (sector == 11)
    {
        if (px > 3248 && genCount == 0)
        {
            areaX = 2912;
            areaWidth = 544;
            genCount++;
        }
        
        if (px > 3328 && genCount == 1)
        {
            with (o09_ArcadeWall)
                alarm[0] = 1;
            
            genCount++;
        }
    }
    else if (sector == 12)
    {
    }
    else if (sector == 13)
    {
        if (killCount >= 4)
        {
            areaWidth = screenWidth * 4;
            instance_create((_xv + 384) - 48, _yv + 32, o09_GoHand);
            smoothScroll = true;
            killCount = 0;
            genCount = 0;
            sector++;
            scr09_DestroyVisibleEnemies();
        }
    }
    else if (sector == 14)
    {
        if (oPlayer.x > (screenWidth * 2))
        {
            areaX = screenWidth;
            areaWidth = screenWidth * 2;
        }
        
        if (genCount == 0)
        {
            if (oPlayer.x > ((screenWidth * 2) + 112))
            {
                instance_create(752, 992, o09_eGruntPit);
                instance_create(784, 992, o09_eGruntPit);
                genCount++;
            }
        }
        else if (genCount == 1)
        {
            if (oPlayer.x > ((screenWidth * 2) + 112 + 32))
            {
                obj = instance_create(688, 984, o09_eKarate);
                obj.state = -2;
                obj = instance_create(1168, 1008, o09_eCool);
                obj.state = -2;
                genCount++;
            }
        }
        
        if (killCount >= 9)
        {
            areaWidth = screenWidth * 5;
            instance_create((_xv + 384) - 48, _yv + 32, o09_GoHand);
            smoothScroll = true;
            killCount = 0;
            genCount = 0;
            sector++;
            scr09_DestroyVisibleEnemies();
        }
    }
    else if (sector == 15)
    {
        if (oPlayer.x > (screenWidth * 3) && genCount == 0)
        {
            areaX = screenWidth * 2;
            areaWidth = (screenWidth * 2) - 128;
            genCount = 1;
        }
        
        if (oPlayer.x > (areaX + screenWidth) && genCount == 1)
        {
            genCount = 2;
            instance_create(816, 944, o09_SpikeRoller);
            instance_create(800, 976, o09_SpikeRoller);
            instance_create(784, 1008, o09_SpikeRoller);
            obj = instance_create(688, 928, o09_SpikeRoller);
            obj.sprite_index = s09_SpikeVehicle;
        }
    }
    else if (sector == 151)
    {
        if (genCount == 0)
        {
            if (px > 2240)
            {
                instance_create(_xv + 384 + 32, 1008, o09_eUFO);
                genCount++;
            }
        }
        else if (genCount == 1)
        {
            if (px > 2400)
            {
                obj = instance_create(_xv - 32, 992, o09__eGrunt);
                obj.state = -2;
                obj = instance_create(_xv - 96, 1008, o09_eCool);
                obj.state = -2;
                obj = instance_create(_xv - 48, 1024, o09__eGrunt);
                obj.state = -2;
                obj = instance_create(_xv + 384 + 32, 992, o09__eGrunt);
                obj.state = -2;
                obj = instance_create(_xv + 384 + 96, 1008, o09_eCool);
                obj.state = -2;
                obj = instance_create(_xv + 384 + 48, 1024, o09_eKnifer);
                obj.state = -2;
                genCount++;
            }
        }
        
        if (killCount >= 10)
        {
            areaWidth += screenWidth;
            instance_create((_xv + 384) - 48, _yv + 32, o09_GoHand);
            smoothScroll = true;
            killCount = 0;
            genCount = 0;
            sector = 16;
            scr09_DestroyVisibleEnemies();
        }
    }
    else if (sector == 16)
    {
        if (killCountBig >= 3)
        {
            with (oPlayer)
            {
                if (hp > 0)
                {
                    muteBGM();
                    
                    with (o09__Game)
                        scrSfx(soundTractorBeamLoop, 80, true);
                    
                    instance_create(x, y, o09_ufoLight);
                    obj = instance_create(x, y, o09_PlayerAbduct);
                    
                    if (player == 0)
                    {
                        if (o09__Game.p1_type == 1)
                            obj.sprite_index = s09_pCatAbduct;
                        else if (o09__Game.p1_type == 2)
                            obj.sprite_index = s09_pVictorAbduct;
                        else if (o09__Game.p1_type == 3)
                            obj.sprite_index = s09_pAmyAbduct;
                    }
                    else if (o09__Game.p2_type == 1)
                    {
                        obj.sprite_index = s09_pCatAbduct;
                    }
                    else if (o09__Game.p2_type == 2)
                    {
                        obj.sprite_index = s09_pVictorAbduct;
                    }
                    else if (o09__Game.p2_type == 3)
                    {
                        obj.sprite_index = s09_pAmyAbduct;
                    }
                }
                
                instance_destroy();
            }
            
            scr09_DestroyVisibleEnemies();
        }
    }
    else if (sector == 17)
    {
    }
    else if (sector == 18)
    {
        if (killCount >= 2)
            scr09_EndStage();
    }
    else if (sector == 19)
    {
    }
    else if (sector == 20)
    {
        if (genCount == 0 || genCount == 1)
        {
            if (killCount >= 1)
            {
                with (o09_DoorBeach1)
                {
                    if (!open && x > o09__Game.areaX && x < (o09__Game.areaX + o09__Game.areaWidth))
                    {
                        if (spawnCount == 0)
                        {
                            with (o09__Game)
                                scrSfx(soundDoorOpen, 50);
                        }
                        
                        open = 1;
                        openDraw = 1;
                        spawnCount++;
                        alarm[0] = openTimer;
                        instance_create(x + 24, y + 64, o09_eGruntDoor);
                        o09__Game.genCount += 1;
                    }
                }
            }
        }
        else if (killCount >= 8)
        {
            areaWidth = screenWidth * 2;
            instance_create((_xv + 384) - 48, _yv + 32, o09_GoHand);
            smoothScroll = true;
            killCount = 0;
            genCount = 0;
            sector++;
            scr09_DestroyVisibleEnemies();
        }
    }
    else if (sector == 21)
    {
        if (killCount >= 7)
        {
            areaWidth = screenWidth * 4;
            instance_create((_xv + 384) - 48, _yv + 32, o09_GoHand);
            smoothScroll = true;
            killCount = 0;
            genCount = 0;
            sector++;
            scr09_DestroyVisibleEnemies();
        }
    }
    else if (sector == 22)
    {
        if (oPlayer.x > (screenWidth * 2))
        {
            areaX = screenWidth;
            areaWidth = screenWidth * 2;
        }
        
        if (genCount == 0)
        {
            if (oPlayer.x > ((screenWidth * 2) + 128))
            {
                obj = instance_create(640, 1496, o09_eClown);
                obj.state = -2;
                obj = instance_create(640, 1520, o09_eClown);
                obj.state = -2;
                genCount = 1;
            }
        }
        else if (genCount == 1 && killCount >= 2)
        {
            with (o09__Game)
                scrSfx(soundGlassShatter, 70);
            
            obj = instance_create(992, 1376, o09_eClown);
            obj.state = 299;
            obj.ignoreCollisionUntilLanded = true;
            instance_create(976, 1360, o09_WindowBreak);
            
            with (obj)
            {
                instance_create(x, y - 16, o09_iGlassPiece);
                instance_create(x - 16, y + 16, o09_iGlassPiece);
                instance_create(x + 16, y + 16, o09_iGlassPiece);
            }
            
            genCount = 2;
        }
        
        if (killCount >= 7)
        {
            obj = instance_create(1360, 1504, o09_npcScared);
            obj.walkSpeed = 2;
            obj = instance_create(1360, 1528, o09_npcScared);
            obj.walkSpeed = 3;
            areaWidth = screenWidth * 5;
            instance_create((_xv + 384) - 48, _yv + 32, o09_GoHand);
            smoothScroll = true;
            killCount = 0;
            genCount = 0;
            sector++;
            scr09_DestroyVisibleEnemies();
        }
    }
    else if (sector == 23)
    {
        if (oPlayer.x > (screenWidth * 3))
        {
            areaX = screenWidth * 2;
            areaWidth = screenWidth * 3;
        }
        
        if (genCount == 0 && px > 1632)
        {
            obj = instance_create(1632 - screenWidth, 1456, o09_eKarate);
            obj.state = -2;
            obj = instance_create(1632 - screenWidth - 16, 1464, o09_eKarate);
            obj.state = -2;
            obj = instance_create(1632 - screenWidth - 8, 1464, o09_eKarate);
            obj.state = -2;
            genCount += 1;
        }
        
        if (killCount >= 10)
        {
            areaWidth = 2944 - areaX;
            instance_create((_xv + 384) - 48, _yv + 32, o09_GoHand);
            smoothScroll = true;
            killCount = 0;
            genCount = 0;
            sector++;
            scr09_DestroyVisibleEnemies();
        }
    }
    else if (sector == 24)
    {
        if (genCount == 0)
        {
            if (px > 2224)
            {
                instance_create(_xv + 384 + 32, 1488, o09_eUFO);
                genCount++;
            }
        }
        else if (genCount == 1 && oPlayer.x > 2640)
        {
            autoScroll = true;
            alarm[2] = 2;
            areaWidth = screenWidth * 2;
            areaX = 2944 - areaWidth;
            
            with (o09_eOcto)
                vspeed = -1;
            
            genCount++;
        }
    }
    else if (sector == 25)
    {
        if (genCount == 0 && killCount >= 1)
        {
            obj = instance_create(_xv - 16, 1864, o09_eKarate);
            obj.state = -2;
            obj = instance_create(_xv - 16 - 24, 1880, o09_eKarate);
            obj.state = -2;
            obj = instance_create(_xv - 16 - 8, 1896, o09_eKnifer);
            obj.state = -2;
            genCount++;
        }
        else if (killCount >= 13)
        {
            areaWidth = screenWidth * 4;
            instance_create((_xv + 384) - 48, _yv + 32, o09_GoHand);
            smoothScroll = true;
            killCount = 0;
            genCount = 0;
            sector++;
            scr09_DestroyVisibleEnemies();
        }
    }
    else if (sector == 26)
    {
        if (oPlayer.x > (screenWidth * 2))
        {
            areaX = screenWidth;
            areaWidth = screenWidth * 3;
        }
        
        if (killCount >= 6)
        {
            with (o09_DoorMansion)
            {
                with (o09__Game)
                    scrSfx(soundDoorOpen, 50);
                
                open = 1;
                openDraw = 1;
                canExit = true;
            }
            
            with (o09_DoorBlock)
            {
                if (x > o09__Game.areaX && x < (o09__Game.areaX + o09__Game.areaWidth))
                    instance_destroy();
            }
            
            killCount = 0;
            genCount = 0;
            sector++;
            scr09_DestroyVisibleEnemies();
        }
    }
    else if (sector == 27)
    {
        if (scr09_GameFadeIn())
        {
            bgmTrig = false;
            areaX = 1920;
            areaY = 1776;
            areaWidth = screenWidth * 2;
            
            with (oPlayer)
                instance_destroy();
            
            instance_create(1872, 1940, o09_PlayerEnter);
            
            if (numPlayers == 2)
            {
                obj = instance_create(1872, 1972, o09_PlayerEnter);
                obj.player = 1;
            }
            
            killCount = 0;
            genCount = 0;
            sector++;
        }
    }
    else if (sector == 28)
    {
        if (killCount >= 11)
        {
            areaWidth = (screenWidth * 3.5) + 64;
            instance_create((_xv + 384) - 48, _yv + 32, o09_GoHand);
            smoothScroll = true;
            killCount = 0;
            genCount = 0;
            sector = 281;
            scr09_DestroyVisibleEnemies();
        }
    }
    else if (sector == 281)
    {
        if (killCount >= 16)
        {
            areaWidth = screenWidth * 4.5;
            instance_create((_xv + 384) - 48, _yv + 32, o09_GoHand);
            smoothScroll = true;
            killCount = 0;
            genCount = 0;
            sector = 29;
            scr09_DestroyVisibleEnemies();
        }
    }
    else if (sector == 29)
    {
        if (killCount >= 6)
        {
            with (o09_DoorElevator)
            {
                with (o09__Game)
                    scrSfx(soundElevator, 50);
                
                open = 1;
                openDraw = 1;
                canExit = true;
            }
            
            with (o09_DoorBlock)
            {
                if (x > o09__Game.areaX && x < (o09__Game.areaX + o09__Game.areaWidth))
                    instance_destroy();
            }
            
            killCount = 0;
            genCount = 0;
            sector++;
            scr09_DestroyVisibleEnemies();
        }
    }
    else if (sector == 30)
    {
        if (scr09_GameFadeIn())
        {
            bgmTrig = false;
            areaX = 1536;
            areaY = 240;
            areaWidth = screenWidth;
            event_user(2);
            
            with (o09__Player)
            {
                if (player == 0)
                    x = 1696;
                else
                    x = 1760;
                
                y = 416;
            }
            
            alarm[4] = 120;
            killCount = 0;
            genCount = 0;
            sector++;
        }
    }
    else if (sector == 31)
    {
        if (killCount < 16)
        {
            elevatorBackup++;
            
            with (o09__eGrunt)
            {
                if (hp > 0 && x > _xv && x < (_xv + 384) && y > _yv && y < (_yv + 216))
                    o09__Game.elevatorBackup = 0;
            }
            
            if (elevatorBackup >= elevatorBackupThresh)
                killCount = 16;
        }
        
        if (killCount >= 16)
        {
            genCount += 1;
            
            if (genCount >= 120)
            {
                muteBGM();
                scrSfx(soundTransition, 80);
                alarm[4] = -1;
                
                with (oGame)
                    fadeOut = true;
                
                genCount = 0;
                sector++;
                scr09_DestroyVisibleEnemies();
                scr09_StoreWeapons();
            }
        }
    }
    else if (sector == 32)
    {
        if (scr09_GameFadeIn())
        {
            with (o09__Game)
            {
                areaX = 3072;
                areaY = 1360;
                areaWidth = screenWidth;
            }
            
            with (oPlayer)
                instance_destroy();
            
            instance_create(2976, 1504, o09_PlayerEnter);
            
            if (numPlayers == 2)
            {
                obj = instance_create(2976, 1536, o09_PlayerEnter);
                obj.player = 1;
            }
            
            with (o09_eSmeckTable)
                alarm[0] = 120;
            
            sector++;
            killCount = 0;
            genCount = 0;
        }
    }
    else if (sector == 33)
    {
    }
}
