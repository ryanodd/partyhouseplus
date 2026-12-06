function scr51_Interact(arg0)
{
    if (!verify(arg0))
        return false;
    
    var _floodHeight = 0;
    
    with (o51_Toilet)
        _floodHeight = saveState[0] - 1;
    
    _floodHeight = clamp(_floodHeight, 0, 6);
    
    if (arg0.hasText)
    {
        var _str = scr51_String("default_thing");
        
        switch (arg0.object_index)
        {
            case o51_DoorLockedAbove:
            case o51_DoorLocked:
            case o51_DoorLockedRight:
                scrSfx(soundLocked, 50);
                _str = scr51_String("interact_door_locked");
                break;
            
            case o51_DoorUnlockedAbove:
            case o51_DoorUnlocked:
            case o51_DoorUnlockedLeft:
                scrSfx(soundUnlock, 50);
                _str = scr51_String("interact_unlock_door");
                break;
            
            case o51_Plant_Generic:
                _str = scr51_String("interact_a_plant");
                break;
            
            case o51_TrashCanGeneric:
                _str = scr51_String("interact_a_trash_can");
                break;
            
            case o51_Keyboard:
                _str = scr51_String("interact_a_keyboard");
                break;
            
            case o51_GameController:
                _str = scr51_String("interact_a_controller");
                break;
            
            case o51_FilingCabinetGeneric:
                _str = scr51_String("interact_a_filing_cabinet");
                break;
            
            case o51_PhilosophyBook:
                _str = scr51_String("interact_a_weird_book");
                break;
            
            case o51_MarkerCup:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_pen_cup_1");
                else if (arg0.saveState[0] == 1)
                    _str = scr51_String("interact_pen_cup_2");
                else if (arg0.saveState[0] == 2)
                    _str = scr51_String("interact_pen_cup_3");
                
                break;
            
            case o51_GraphPaper:
                _str = scr51_String("interact_a_graph_paper");
                break;
            
            case o51_DiskStackGeneric:
                _str = scr51_String("interact_a_stack_disks");
                break;
            
            case o51_CoffeeOffice:
                _str = scr51_String("interact_a_coffee");
                break;
            
            case o51_CouchGeneric:
                _str = scr51_String("interact_a_couch");
                break;
            
            case o51_Synthesizer:
                _str = scr51_String("interact_a_synthesizer");
                break;
            
            case o51_Fire:
                _str = scr51_String("interact_a_fire");
                break;
            
            case o51_OrangeCouch:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_orange_couch_1");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_orange_couch_2");
                    arg0.saveState[0] = 0;
                }
                
                break;
            
            case o51_Cake:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_cake_1");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_cake_2");
                    arg0.saveState[0] = 2;
                }
                else if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_cake_3");
                    arg0.saveState[0] = 0;
                }
                
                break;
            
            case o51_BreakerBox:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_breaker_box_1");
                }
                else if (arg0.saveState[0] == 1)
                {
                    scrSfx(soundBreakerSwitch, 50);
                    _str = scr51_String("interact_breaker_box_2");
                    arg0.saveState[0] = 2;
                    
                    with (o51_LX1)
                        saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_breaker_box_3");
                }
                
                break;
            
            case o51_LX1:
                if (arg0.saveState[0] == 0)
                {
                    scrSfx(soundLXNoJuice, 50);
                    _str = scr51_String("interact_LXI_1");
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_LXI_2");
                }
                else if (arg0.saveState[0] == 2)
                {
                    if (verify(o51_Player))
                    {
                        if (o51_Player.saveState[0] == 0)
                        {
                            _str = scr51_String("interact_LXI_3");
                        }
                        else
                        {
                            muteBGM();
                            scrSfx(soundLXPlay, 50);
                            _str = scr51_String("interact_LXI_4");
                            arg0.saveState[0] = 3;
                        }
                    }
                }
                else if (arg0.saveState[0] == 4)
                {
                    _str = scr51_String("interact_LXI_5");
                    arg0.saveState[0] = 5;
                }
                else if (arg0.saveState[0] == 5)
                {
                    muteBGM();
                    scrSfx(soundLXPlay, 50);
                    _str = scr51_String("interact_LXI_6");
                    arg0.saveState[0] = 6;
                }
                
                break;
            
            case o51_CatsEyes:
                if (arg0.saveState[0] == 0)
                {
                    scrSfx(soundCatRunaway, 50);
                    _str = scr51_String("interact_cats_eyes");
                    arg0.saveState[0] = 1;
                }
                else
                {
                    _str = scr51_String("default_interact");
                }
                
                break;
            
            case o51_Box_Disk:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_box_disk_1");
                else
                    _str = scr51_String("interact_box_disk_2");
                
                break;
            
            case o51_Puddle:
                _str = scr51_String("interact_puddle");
                break;
            
            case o51_UtilityShelf:
                if (_floodHeight < 1)
                    _str = scr51_String("interact_utility_shelf_1");
                else
                    _str = scr51_String("interact_utility_shelf_2");
                
                break;
            
            case o51_MetalDoor:
                scrSfx(soundLocked, 50);
                
                if (_floodHeight < 1)
                    _str = scr51_String("interact_metal_door_1");
                else
                    _str = scr51_String("interact_metal_door_2");
                
                break;
            
            case o51_FilingCabinet:
                if (_floodHeight < 1)
                    _str = scr51_String("interact_filing_cabinet_1");
                else
                    _str = scr51_String("interact_filing_cabinet_2");
                
                break;
            
            case o51_Grate:
                if (_floodHeight < 4)
                {
                    _str = scr51_String("default_interact");
                }
                else if (_floodHeight == 4)
                {
                    _str = scr51_String("interact_grate_1");
                }
                else if (_floodHeight == 5)
                {
                    if (arg0.saveState[0] == 0)
                    {
                        _str = scr51_String("interact_grate_2");
                        arg0.saveState[0] = 1;
                    }
                    else
                    {
                        _str = scr51_String("interact_grate_3");
                    }
                }
                
                break;
            
            case o51_DoorFloodRight:
                scrSfx(soundLocked, 50);
                _str = scr51_String("interact_door_flood_right");
                break;
            
            case o51_PaperFlower:
                _str = scr51_String("interact_paper_flower");
                break;
            
            case o51_StrayPapers:
                _str = scr51_String("interact_stray_papers");
                break;
            
            case o51_BoxFlood:
                _str = scr51_String("interact_box_flood_1");
                break;
            
            case o51_BoxFlood2:
                _str = scr51_String("interact_box_flood_2");
                break;
            
            case o51_StrayPapersFlood:
                _str = scr51_String("interact_stray_papers_flood");
                break;
            
            case o51_Box_TaxForms:
                _str = scr51_String("interact_tax_forms");
                arg0.saveState[0] = 1;
                break;
            
            case o51_Box_BoardGame:
                if (arg0.saveState[0] == 0)
                {
                    arg0.bufferedSound = soundPlaceItem;
                    _str = scr51_String("interact_box_board_game_1");
                    arg0.saveState[0]++;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_box_board_game_2");
                }
                
                break;
            
            case o51_BoardGame:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_board_game_1");
                else if (arg0.saveState[0] == 1)
                    _str = scr51_String("interact_board_game_2");
                
                break;
            
            case o51_Box_LXStar:
                if (arg0.saveState[0] == 0)
                {
                    scrSfx(soundOpen, 50);
                    _str = scr51_String("interact_box_LX_star_1");
                    arg0.saveState[0]++;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_box_LX_star_2");
                }
                
                break;
            
            case o51_LXStar:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_LX_star_1");
                else if (arg0.saveState[0] == 1)
                    _str = scr51_String("interact_LX_star_2");
                else if (arg0.saveState[0] == 2)
                    _str = scr51_String("interact_LX_star_3");
                else if (arg0.saveState[0] == 3)
                    _str = scr51_String("interact_LX_star_4");
                
                break;
            
            case o51_Box_Smolski:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_box_smolskis_1");
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_box_smolskis_2");
                }
                else if (arg0.saveState[0] == 2)
                {
                    scrSfx(soundOpen, 50);
                    _str = scr51_String("interact_box_smolskis_3");
                    arg0.image_index = 1;
                }
                else
                {
                    _str = scr51_String("interact_box_smolskis_4");
                }
                
                break;
            
            case o51_PirateShip:
                if (verify(o51_Box_Smolski))
                {
                    if (o51_Box_Smolski.saveState[1] <= 1)
                    {
                        _str = scr51_String("interact_pirate_ship_1");
                        o51_Box_Smolski.saveState[1] = 1;
                    }
                    else if (o51_Box_Smolski.saveState[1] == 2)
                    {
                        _str = scr51_String("interact_pirate_ship_2");
                    }
                    else if (o51_Box_Smolski.saveState[1] == 3)
                    {
                        _str = scr51_String("interact_pirate_ship_3");
                        o51_Box_Smolski.saveState[1] = 4;
                    }
                }
                
                break;
            
            case o51_GerrySmolski:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_gerry_smolski_1");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_gerry_smolski_2");
                    arg0.saveState[0] = 2;
                }
                else if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_gerry_smolski_3");
                    arg0.saveState[0] = 3;
                }
                else if (arg0.saveState[0] == 3)
                {
                    if (arg0.saveState[1] == (arg0.startingState + 3))
                        _str = scr51_String("interact_gerry_smolski_7");
                    else if ((arg0.saveState[1] % 3) == 0)
                        _str = scr51_String("interact_gerry_smolski_4");
                    else if ((arg0.saveState[1] % 3) == 1)
                        _str = scr51_String("interact_gerry_smolski_5");
                    else if ((arg0.saveState[1] % 3) == 2)
                        _str = scr51_String("interact_gerry_smolski_6");
                    
                    arg0.saveState[1]++;
                }
                
                break;
            
            case o51_BobySmolski:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_boby_smolski_1");
                    arg0.saveState[0] = 1;
                }
                else
                {
                    _str = scr51_String("interact_boby_smolski_2");
                    arg0.saveState[0] = 0;
                }
                
                break;
            
            case o51_FloodBottom:
                _str = scr51_String("default_interact");
                break;
            
            case o51_BikeParts:
                _str = scr51_String("interact_bike_parts");
                break;
            
            case o51_BikeLock:
                _str = scr51_String("interact_bike_lock");
                break;
            
            case o51_Button:
                _str = scr51_String("interact_button");
                break;
            
            case o51_ElevatorDoors:
                var _closed = false;
                
                with (o51_ElevatorDoors)
                {
                    if (scrOnScreen() && elevatorTimer == 0)
                        _closed = true;
                }
                
                if (_closed)
                {
                    _str = scr51_String("interact_elevator_doors");
                    break;
                }
                else
                {
                    _str = scr51_String("default_interact");
                    break;
                }
            
            case o51_UpButton:
                scrSfx(soundElevatorCall, 50);
                _str = scr51_String("interact_elevator_up");
                break;
            
            case o51_DownButton:
                scrSfx(soundElevatorCall, 50);
                _str = scr51_String("interact_elevator_down");
                break;
            
            case o51_DownstairsWindow:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_down_window_1");
                    arg0.saveState[0]++;
                }
                else
                {
                    _str = scr51_String("interact_down_window_2");
                }
                
                break;
            
            case o51_Plant_Cup:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_plant_cup");
                else
                    _str = scr51_String("interact_a_plant");
                
                break;
            
            case o51_PlasticCup:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_plastic_cup");
                
                break;
            
            case o51_PictureUFOAd:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_ufo_ad_1");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_ufo_ad_2");
                    arg0.saveState[0] = 0;
                }
                
                break;
            
            case o51_PictureValbrace:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_pic_knight");
                
                break;
            
            case o51_PictureTourneyPhoto:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_tourney_photo_1");
                    arg0.saveState[0] = 1;
                }
                else
                {
                    _str = scr51_String("interact_tourney_photo_2");
                    arg0.saveState[0] = 0;
                }
                
                break;
            
            case o51_PictureArticle:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_pic_article_1");
                    arg0.saveState[0] = 1;
                }
                else
                {
                    _str = scr51_String("interact_pic_article_2");
                    arg0.saveState[0] = 0;
                }
                
                break;
            
            case o51_HobartZang:
                _str = scr51_String("interact_hobart_zang");
                break;
            
            case o51_Dolley:
                _str = scr51_String("interact_dolly");
                break;
            
            case o51_Box_Fallen:
                _str = scr51_String("interact_box_fallen_1");
                break;
            
            case o51_Box_Fallen2:
                _str = scr51_String("interact_box_fallen_2");
                break;
            
            case o51_OldGameFallen:
                _str = scr51_String("interact_game_fallen");
                break;
            
            case o51_Keys:
                _str = scr51_String("interact_keys");
                break;
            
            case o51_BenediktChun:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_chun_1");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_chun_2");
                    arg0.saveState[0] = 2;
                }
                else if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_chun_3");
                    arg0.saveState[0] = 3;
                }
                else if (arg0.saveState[0] == 3)
                {
                    _str = scr51_String("interact_chun_4");
                }
                
                break;
            
            case o51_FrontDoor:
                _str = scr51_String("interact_front_door");
                break;
            
            case o51_LX3_Lobby:
                _str = scr51_String("interact_LX3_lobby");
                break;
            
            case o51_FaizHanek:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_faiz_1");
                    arg0.saveState[0] = 1;
                }
                else
                {
                    _str = scr51_String("interact_faiz_2");
                    arg0.saveState[0] = 0;
                }
                
                break;
            
            case o51_Phone_Lobby:
                if (arg0.saveState[0] == 0)
                {
                    scrSfx(soundPhone1, 50);
                    _str = scr51_String("interact_phone_lobby_1");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    scrSfx(soundPhone2, 50);
                    _str = scr51_String("interact_phone_lobby_2");
                    arg0.saveState[0] = 0;
                }
                else if (arg0.saveState[0] == 2)
                {
                    scrSfx(soundPhone2, 50);
                    _str = scr51_String("interact_phone_lobby_3");
                }
                
                break;
            
            case o51_Box_Lobby:
                if (arg0.saveState[0] == 0)
                    scrSfx(soundOpen, 50);
                
                _str = scr51_String("interact_box_lobby");
                arg0.saveState[0] = 1;
                break;
            
            case o51_MeeshaDanry:
                var _hasLX2 = false;
                var _hasNothing = false;
                var _hasKey = false;
                var _hasDisk = false;
                
                with (o51_Player)
                {
                    if (saveState[1] == 2)
                        _hasLX2 = true;
                    
                    if (saveState[1] == 3)
                        _hasNothing = true;
                    
                    if (saveState[1] == 4)
                        _hasKey = true;
                    
                    if (saveState[1] == 5)
                        _hasDisk = true;
                }
                
                if (arg0.saveState[2] >= 1)
                {
                    if (arg0.saveState[2] == 1)
                    {
                        _str = scr51_String("interact_meesha_1");
                        arg0.saveState[2] = 2;
                    }
                    else
                    {
                        _str = scr51_String("interact_meesha_2");
                        arg0.saveState[2] = 1;
                    }
                }
                else if (_hasDisk)
                {
                    _str = scr51_String("interact_meesha_3");
                }
                else if (_hasKey || _hasNothing)
                {
                    _str = scr51_String("interact_meesha_4");
                }
                else if (_hasLX2)
                {
                    if (arg0.saveState[1] == 0)
                    {
                        _str = scr51_String("interact_meesha_5");
                        
                        with (o51_HueBaker)
                            saveState[0] = 1;
                        
                        arg0.saveState[1] = 1;
                    }
                    else
                    {
                        _str = scr51_String("interact_meesha_6");
                    }
                }
                else if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_meesha_7");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_meesha_8");
                    arg0.saveState[0] = 0;
                }
                
                break;
            
            case o51_HueBaker:
                var _hasLX2 = false;
                var _hasNothing = false;
                var _hasKey = false;
                var _hasDisk = false;
                
                with (o51_Player)
                {
                    if (saveState[1] == 2)
                        _hasLX2 = true;
                    
                    if (saveState[1] == 3)
                        _hasNothing = true;
                    
                    if (saveState[1] == 4)
                        _hasKey = true;
                    
                    if (saveState[1] == 5)
                        _hasDisk = true;
                }
                
                if (_hasDisk)
                {
                    if (arg0.saveState[0] <= 3)
                        _str = scr51_String("interact_hugh_1");
                    else if (arg0.saveState[0] == 4)
                        _str = scr51_String("interact_hugh_2");
                }
                else if (_hasKey)
                {
                    _str = scr51_String("interact_hugh_3");
                }
                else if (_hasLX2 || _hasNothing)
                {
                    if (arg0.saveState[0] == 0)
                        _str = scr51_String("interact_hugh_4");
                    else if (arg0.saveState[0] == 1)
                        _str = scr51_String("interact_hugh_5");
                    else if (arg0.saveState[0] == 2)
                        _str = scr51_String("interact_hugh_6");
                }
                else
                {
                    _str = scr51_String("interact_hugh_7");
                }
                
                break;
            
            case o51_Schematic:
                _str = scr51_String("interact_schematic");
                break;
            
            case o51_LX3_PartBroken:
                _str = scr51_String("interact_LX3_part_broken");
                break;
            
            case o51_LX3_Parts:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_LX3_parts_1");
                    arg0.saveState[0] = 1;
                }
                else
                {
                    _str = scr51_String("interact_LX3_parts_2");
                    arg0.saveState[0] = 0;
                }
                
                break;
            
            case o51_LX3_Complete:
                _str = scr51_String("interact_LX3_complete");
                break;
            
            case o51_LX3_ShippingBox:
                _str = scr51_String("interact_LX3_box");
                break;
            
            case o51_Wallet:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_wallet_1");
                else
                    _str = scr51_String("interact_wallet_2");
                
                break;
            
            case o51_CandyBowl:
                if (arg0.saveState[0] == 0)
                {
                    scrSfx(soundOtherPickup, 50);
                    _str = scr51_String("interact_candy_bowl_1");
                    arg0.saveState[0] = 1;
                }
                else
                {
                    _str = scr51_String("interact_candy_bowl_2");
                }
                
                break;
            
            case o51_LitterBox:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_litter_box_1");
                    arg0.saveState[0] = 1;
                }
                else
                {
                    _str = scr51_String("interact_litter_box_2");
                    arg0.saveState[0] = 0;
                }
                
                break;
            
            case o51_HardwareCouch:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_hard_couch_1");
                    arg0.saveState[0] = 1;
                }
                else
                {
                    _str = scr51_String("interact_hard_couch_2");
                }
                
                break;
            
            case o51_LX2:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_LX2_1");
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_LX2_2");
                }
                else if (arg0.saveState[0] == 2)
                {
                    muteBGM();
                    scrSfx(soundLXPlay, 50);
                    _str = scr51_String("interact_LX2_3");
                }
                else if (arg0.saveState[0] == 3)
                {
                    _str = scr51_String("interact_LX2_4");
                    arg0.saveState[0] = 4;
                }
                else if (arg0.saveState[0] == 4)
                {
                    muteBGM();
                    scrSfx(soundLXPlay, 50);
                    _str = scr51_String("interact_LX2_5");
                    arg0.saveState[0] = 5;
                }
                
                break;
            
            case o51_HardwareCabinet:
                var _hasKey = false;
                var _hasDisk = false;
                
                with (o51_Player)
                {
                    if (saveState[1] == 4)
                        _hasKey = true;
                    
                    if (saveState[1] == 5)
                        _hasDisk = true;
                }
                
                if (arg0.saveState[0] == 2)
                {
                    scrSfx(soundLocked, 50);
                    _str = scr51_String("interact_hard_cab_1");
                }
                else if (_hasDisk)
                {
                    _str = scr51_String("interact_hard_cab_2");
                }
                else if (_hasKey)
                {
                    if (arg0.saveState[0] == 0)
                    {
                        scrSfx(soundUnlock, 50);
                        _str = scr51_String("interact_hard_cab_3");
                    }
                    else if (arg0.saveState[0] == 1)
                    {
                        _str = scr51_String("interact_hard_cab_4");
                    }
                }
                else
                {
                    scrSfx(soundLocked, 50);
                    _str = scr51_String("interact_hard_cab_1");
                }
                
                break;
            
            case o51_Box_NewGames:
                if (arg0.saveState[0] == 0)
                    scrSfx(soundOpen, 50);
                
                _str = scr51_String("interact_box_new_games");
                arg0.saveState[0] = 1;
                break;
            
            case o51_ClosetShelf:
                _str = scr51_String("interact_closet_shelf");
                break;
            
            case o51_Vacuum:
                _str = scr51_String("interact_a_vacuum");
                break;
            
            case o51_StepStool:
                _str = scr51_String("interact_a_step_stool");
                break;
            
            case o51_BoardGameRulebook:
            case o51_BoardGameRulebookRange:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_rule_book_1");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _roll = scrIRandomRange(1, 3);
                    
                    if (_roll == 1)
                        _str = scr51_String("interact_rule_book_2");
                    else if (_roll == 2)
                        _str = scr51_String("interact_rule_book_3");
                    else if (_roll == 3)
                        _str = scr51_String("interact_rule_book_4");
                    
                    arg0.saveState[0] = 2;
                }
                else if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_rule_book_5");
                    arg0.saveState[0] = 0;
                }
                
                break;
            
            case o51_Fridge:
                _str = scr51_String("interact_fridge");
                break;
            
            case o51_Sink:
                _str = scr51_String("interact_a_sink");
                break;
            
            case o51_CatFoodBowl:
                _str = scr51_String("interact_cat_bowl");
                break;
            
            case o51_Cartoon:
                _str = scr51_String("interact_cartoon");
                break;
            
            case o51_Calendar:
                _str = scr51_String("interact_calendar");
                break;
            
            case o51_EggCarton:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_egg_carton_1");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_egg_carton_2");
                    arg0.saveState[0] = 0;
                }
                else if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_egg_carton_3");
                }
                
                break;
            
            case o51_Locust:
                switch (arg0.num)
                {
                    case 0:
                        _str = scr51_String("interact_locust_1");
                        break;
                    
                    case 1:
                        _str = scr51_String("interact_locust_2");
                        break;
                    
                    case 2:
                        _str = scr51_String("interact_locust_3");
                        break;
                    
                    case 3:
                        _str = scr51_String("interact_locust_4");
                        break;
                    
                    case 4:
                        _str = scr51_String("interact_locust_5");
                        break;
                    
                    case 5:
                        _str = scr51_String("interact_locust_6");
                        break;
                }
                
                break;
            
            case o51_DonutBox:
                if (arg0.saveState[0] == 0)
                {
                    scrSfx(soundOtherPickup, 50);
                    _str = scr51_String("interact_donut_1");
                    arg0.saveState[0] = 1;
                }
                else
                {
                    _str = scr51_String("interact_donut_2");
                }
                
                break;
            
            case o51_EsterMac:
                _str = scr51_String("interact_ester_mac");
                break;
            
            case o51_Coffee:
                _str = scr51_String("interact_coffee_smell");
                break;
            
            case o51_KitchenPaper:
                _str = scr51_String("interact_kitchen_paper");
                break;
            
            case o51_Dumpster:
                if (arg0.saveState[0] == 0)
                {
                    if (verify(o51_Player) && o51_Player.saveState[1] == 1)
                    {
                        scrSfx(soundUnlock, 50);
                        _str = scr51_String("interact_dumpster_1");
                    }
                    else
                    {
                        scrSfx(soundLocked, 50);
                        _str = scr51_String("interact_dumpster_2");
                    }
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_dumpster_3");
                }
                else if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_dumpster_4");
                }
                
                break;
            
            case o51_LX2Broken:
                _str = scr51_String("interact_LX2_broken");
                break;
            
            case o51_BikeRack:
                _str = scr51_String("interact_bike_rack");
                break;
            
            case o51_RedCarBack:
                _str = scr51_String("interact_red_car_back");
                break;
            
            case o51_RedCar:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_red_car_1");
                else if (arg0.saveState[0] == 1)
                    _str = scr51_String("interact_red_car_2");
                
                break;
            
            case o51_YellowCar:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_yellow_car_1");
                    
                    with (o51_YellowCar)
                        saveState[0] = 1;
                }
                else
                {
                    _str = scr51_String("interact_yellow_car_2");
                    
                    with (o51_YellowCar)
                        saveState[0] = 0;
                }
                
                break;
            
            case o51_BlueCar1:
                _str = scr51_String("interact_blue_car_1");
                break;
            
            case o51_BlueCar2:
                _str = scr51_String("interact_blue_car_2");
                break;
            
            case o51_WallStain:
                _str = scr51_String("interact_wall_stain");
                break;
            
            case o51_DoorFloodLeft:
                scrSfx(soundLocked, 50);
                _str = scr51_String("interact_door_flood_left");
                break;
            
            case o51_Plant_Cat:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_plant_cat");
                    
                    with (o51_Lancelot2)
                        instance_destroy();
                    
                    scrSfx(soundCatScare, 50);
                    muteBGM();
                }
                else
                {
                    _str = scr51_String("interact_a_plant");
                }
                
                break;
            
            case o51_Plant_Cigarette:
                _str = scr51_String("interact_plant_butts");
                break;
            
            case o51_PictureGroup:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_group_photo_1");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_group_photo_2");
                    arg0.saveState[0] = 0;
                }
                
                break;
            
            case o51_Lancelot:
                var _seenLanceBefore = false;
                
                with (o51_LX3_Milk)
                {
                    if (saveState[0] >= 1)
                        _seenLanceBefore = true;
                }
                
                if (arg0.saveState[0] == 0)
                {
                    if (!_seenLanceBefore)
                        _str = scr51_String("interact_lance_1");
                    else
                        _str = scr51_String("interact_lance_2");
                    
                    arg0.saveState[0] = 1;
                }
                else if (!_seenLanceBefore)
                {
                    _str = scr51_String("interact_lance_3");
                }
                else
                {
                    _str = scr51_String("interact_lance_4");
                }
                
                break;
            
            case o51_UpstairsWindow:
                if (verify(o51_Box_Smolski) && !instance_exists(o51_BobySmolski) && o51_Box_Smolski.saveState[0] >= 3 && arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_up_window_1");
                    arg0.saveState[0] = 1;
                }
                else
                {
                    _str = scr51_String("interact_up_window_2");
                }
                
                break;
            
            case o51_GrasshopperStatue:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_grass_statue_1");
                    arg0.saveState[0] = 1;
                }
                else
                {
                    _str = scr51_String("interact_grass_statue_2");
                    arg0.saveState[0] = 0;
                }
                
                break;
            
            case o51_TrashCanKarla:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_trash_can_karla");
                else if (arg0.saveState[0] == 1)
                    _str = scr51_String("interact_trash_can_karla_2");
                
                break;
            
            case o51_PaperStacks:
                _str = scr51_String("interact_paper_stacks");
                break;
            
            case o51_SmallerPaperStack:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_copier_paper_2");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_copier_paper_3");
                    arg0.saveState[0] = 0;
                }
                
                break;
            
            case o51_Binder:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_binder_1");
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_binder_2");
                }
                else if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_binder_3");
                }
                else if (arg0.saveState[0] == 3)
                {
                    _str = scr51_String("interact_binder2_1");
                    arg0.saveState[0] = 4;
                }
                else if (arg0.saveState[0] == 4)
                {
                    _str = scr51_String("interact_binder2_2");
                    arg0.saveState[0] = 3;
                }
                
                break;
            
            case o51_FilingCabinet2:
                switch (arg0.saveState[0])
                {
                    case 0:
                        _str = scr51_String("interact_file_cab_1");
                        arg0.saveState[0]++;
                        break;
                    
                    case 1:
                        _str = scr51_String("interact_file_cab_2");
                        arg0.saveState[0]++;
                        break;
                    
                    case 2:
                        _str = scr51_String("interact_file_cab_3");
                        arg0.saveState[0]++;
                        break;
                    
                    case 3:
                        _str = scr51_String("interact_file_cab_4");
                        arg0.saveState[0]++;
                        break;
                    
                    case 4:
                        _str = scr51_String("interact_file_cab_5");
                        arg0.saveState[0]++;
                        break;
                    
                    case 5:
                        _str = scr51_String("interact_file_cab_6");
                        arg0.saveState[0]++;
                        break;
                    
                    case 6:
                        _str = scr51_String("interact_file_cab_7");
                        arg0.saveState[0]++;
                        break;
                    
                    case 7:
                        _str = scr51_String("interact_file_cab_8");
                        arg0.saveState[0] = 0;
                        break;
                    
                    case 8:
                        _str = scr51_String("interact_file_cab_9");
                }
                
                break;
            
            case o51_KarlaJay:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_karla_1");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_karla_2");
                }
                else if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_karla_3");
                }
                
                break;
            
            case o51_ShowerDoorLeft:
                scrSfx(soundLocked, 50);
                _str = scr51_String("interact_shower_door_left");
                break;
            
            case o51_CatsEyes2:
                if (arg0.saveState[0] == 0)
                {
                    scrSfx(soundCatRunaway, 50);
                    _str = scr51_String("interact_cats_eyes2_1");
                    arg0.saveState[0] = 1;
                }
                else
                {
                    scrSfx(soundKnock, 50);
                    _str = scr51_String("interact_cats_eyes2_2");
                }
                
                break;
            
            case o51_Toilet:
                if (arg0.saveState[1] == 0)
                {
                    scrSfx(soundKnock, 50);
                    _str = scr51_String("interact_toilet_1");
                }
                else if (arg0.saveState[1] == 1)
                {
                    scrSfx(soundToiletFlush, 50, false, false);
                    _str = scr51_String("interact_toilet_2");
                    arg0.saveState[0]++;
                    
                    with (o51_Box_Smolski)
                    {
                        if (saveState[0] >= 2 && saveState[1] < 3)
                            saveState[1] = 3;
                        else if (saveState[1] == 3)
                            saveState[1] = 4;
                    }
                }
                
                break;
            
            case o51_PaperBathroom:
                _str = scr51_String("interact_bath_paper");
                break;
            
            case o51_BathroomStall:
                if (arg0.saveState[0] == 0)
                {
                    scrSfx(soundHoarseVoice, 50);
                    _str = scr51_String("interact_bath_stall_1");
                }
                else if (arg0.saveState[0] == 1)
                {
                    scrSfx(soundKnock, 50);
                    _str = scr51_String("interact_bath_stall_2");
                }
                
                break;
            
            case o51_BathroomStall2:
                scrSfx(soundKnock, 50);
                _str = scr51_String("interact_bath_stall2");
                break;
            
            case o51_BathroomMirror:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_bath_mirror_alt");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_bath_mirror_alt2");
                    arg0.saveState[0] = 2;
                }
                else if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_bath_mirror");
                }
                
                break;
            
            case o51_PictureFlower:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_blue_flower");
                
                break;
            
            case o51_Shower:
                if (!instance_exists(o51_DrainBug))
                    _str = scr51_String("interact_shower_1");
                else
                    _str = scr51_String("interact_shower_2");
                
                break;
            
            case o51_SoapDispenser:
                if (!instance_exists(o51_DrainBug))
                    _str = scr51_String("interact_soap_1");
                else
                    _str = scr51_String("interact_soap_2");
                
                break;
            
            case o51_ShowerDrain:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_shower_drain_1");
                else if (arg0.saveState[0] == 1)
                    _str = scr51_String("interact_shower_drain_2");
                
                break;
            
            case o51_DrainBug:
                _str = scr51_String("interact_drain_bug");
                break;
            
            case o51_GymShelf:
                _str = scr51_String("interact_gym_shelf_1");
                break;
            
            case o51_GymShelf2:
                _str = scr51_String("interact_gym_shelf_2");
                break;
            
            case o51_FreeWeight:
                _str = scr51_String("interact_free_weight");
                break;
            
            case o51_GymBenchPress:
                _str = scr51_String("interact_bench_press");
                break;
            
            case o51_GymMat:
                _str = scr51_String("interact_gym_mat");
                break;
            
            case o51_WaterBottle:
                _str = scr51_String("interact_water_bottle");
                break;
            
            case o51_HeadBand:
                _str = scr51_String("interact_headband");
                break;
            
            case o51_ShowerDoorUp:
                scrSfx(soundLocked, 50);
                _str = scr51_String("interact_shower_door_up");
                break;
            
            case o51_GymChart:
                _str = scr51_String("interact_gym_chart");
                break;
            
            case o51_GymBike:
                _str = scr51_String("interact_exercise_bike");
                break;
            
            case o51_UnmadeBed:
                _str = scr51_String("interact_bed_unmade");
                break;
            
            case o51_MadeBed:
                _str = scr51_String("interact_bed_made");
                break;
            
            case o51_LevinBed:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_bed_levin_1");
                else
                    _str = scr51_String("interact_bed_levin_2");
                
                break;
            
            case o51_KCLevinSleeping:
                _str = scr51_String("interact_kc_sleep");
                break;
            
            case o51_KCLevin:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_kc_1");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_kc_2");
                    arg0.saveState[0] = 2;
                }
                else if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_kc_3");
                    arg0.saveState[0] = 2;
                }
                
                break;
            
            case o51_Printer:
                _str = scr51_String("interact_printer");
                break;
            
            case o51_LitterBox2:
                _str = scr51_String("interact_litter_box2");
                break;
            
            case o51_CopierPaper:
                _str = scr51_String("interact_copier_paper");
                break;
            
            case o51_UpstairsHallwayWindow:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_up_hall_window_1");
                    arg0.saveState[0] = 1;
                }
                else
                {
                    _str = scr51_String("interact_up_hall_window_2");
                }
                
                break;
            
            case o51_FrankieStatue:
                _str = scr51_String("interact_frankie");
                break;
            
            case o51_FloorTape:
                _str = scr51_String("interact_floor_tape");
                break;
            
            case o51_Balloon:
                _str = scr51_String("interact_balloon");
                break;
            
            case o51_PartyTable:
                _str = scr51_String("interact_party_table");
                break;
            
            case o51_DoorLockedSpinzer:
                _str = scr51_String("interact_spinz_door");
                break;
            
            case o51_DoorLockedAudio:
                scrSfx(soundLocked, 50);
                _str = scr51_String("interact_audio_room");
                break;
            
            case o51_SpinzerWindow:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_spinz_window_1");
                else
                    _str = scr51_String("interact_spinz_window_2");
                
                break;
            
            case o51_IanSpinzer:
                if (arg0.saveState[0] == 0)
                {
                    if (arg0.destroyTimer)
                        _str = scr51_String("interact_spinz_1");
                    else
                        _str = scr51_String("interact_spinz_2");
                    
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_spinz_3");
                    arg0.saveState[0] = 2;
                }
                else if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_spinz_4");
                    arg0.saveState[0] = 0;
                }
                else if (arg0.saveState[0] == 3)
                {
                    _str = scr51_String("interact_spinz_5");
                    
                    with (o51_Player)
                        saveState[2] = 7;
                }
                
                break;
            
            case o51_Plant_Milk:
                _str = scr51_String("interact_plant_milk");
                break;
            
            case o51_PictureNightManor:
                _str = scr51_String("interact_night_art");
                break;
            
            case o51_PictureHorrorMovie:
                _str = scr51_String("interact_horror_poster");
                break;
            
            case o51_DiskStackMilk:
                _str = scr51_String("interact_game_stack");
                break;
            
            case o51_MilkPaper:
                _str = scr51_String("interact_milk_docs");
                break;
            
            case o51_Notepad:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_notepad_1");
                else if (arg0.saveState[0] == 1)
                    _str = scr51_String("interact_notepad_2");
                else if (arg0.saveState[0] == 2)
                    _str = scr51_String("interact_notepad_3");
                
                break;
            
            case o51_LX3_Milk:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_LX3_milk_1");
                    
                    with (o51_Lancelot)
                        instance_destroy();
                    
                    scrSfx(soundCatScare, 50);
                    muteBGM();
                }
                else if (arg0.saveState[1] == 0)
                {
                    _str = scr51_String("interact_LX3_milk_2");
                }
                else if (arg0.saveState[1] == 1)
                {
                    _str = scr51_String("interact_LX3_milk_3");
                }
                else if (arg0.saveState[1] == 2)
                {
                    _str = scr51_String("interact_LX3_milk_4");
                }
                else if (arg0.saveState[1] == 3)
                {
                    _str = scr51_String("interact_LX3_milk_5");
                }
                else if (arg0.saveState[1] == 4)
                {
                    _str = scr51_String("interact_LX3_milk_6");
                }
                else if (arg0.saveState[1] == 5)
                {
                    muteBGM();
                    scrSfx(soundLXPlay, 50);
                    _str = scr51_String("interact_LX3_milk_7");
                }
                else if (arg0.saveState[1] == 6)
                {
                    _str = scr51_String("interact_LX3_milk_8");
                    arg0.saveState[1] = 7;
                }
                else if (arg0.saveState[1] == 7)
                {
                    muteBGM();
                    scrSfx(soundLXPlay, 50);
                    arg0.saveState[1] = 8;
                    _str = scr51_String("interact_LX3_milk_9");
                }
                
                break;
            
            case o51_Lancelot2:
                var _seenLanceBefore = false;
                
                with (o51_Plant_Cat)
                {
                    if (saveState[0] >= 1)
                        _seenLanceBefore = true;
                }
                
                if (arg0.saveState[0] == 0)
                {
                    if (!_seenLanceBefore)
                        _str = scr51_String("interact_lance2_1");
                    else
                        _str = scr51_String("interact_lance2_2");
                    
                    arg0.saveState[0] = 1;
                }
                else if (!_seenLanceBefore)
                {
                    _str = scr51_String("interact_lance2_3");
                }
                else
                {
                    _str = scr51_String("interact_lance2_4");
                }
                
                break;
            
            case o51_LancelotSleeping:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_lance_sleep");
                
                break;
            
            case o51_LevinPaper:
                _str = scr51_String("interact_kc_paper");
                break;
            
            case o51_Waldorf:
                _str = scr51_String("interact_waldorf");
                break;
            
            case o51_FilingCabinetLevin:
                _str = scr51_String("interact_kc_cabinet");
                break;
            
            case o51_LX3_Levin:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_kc_LX3_1");
                else if (arg0.saveState[0] == 1)
                    _str = scr51_String("interact_kc_LX3_2");
                
                break;
            
            case o51_KCLevinWorking:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_kc_work_1");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_kc_work_2");
                    arg0.saveState[0] = 2;
                }
                else if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_kc_work_3");
                    arg0.saveState[0] = 0;
                }
                
                break;
            
            case o51_LittleBuddySketch:
                _str = scr51_String("interact_little_buddy_sketch");
                break;
            
            case o51_LanilaPaper:
                _str = scr51_String("interact_lanila_paper");
                break;
            
            case o51_PictureGameShow:
                _str = scr51_String("interact_lanila_photo");
                break;
            
            case o51_LX3_Lanila:
                _str = scr51_String("interact_lanila_LX3");
                break;
            
            case o51_PizzaBox:
                if (arg0.saveState[0] == 0)
                {
                    scrSfx(soundOpen, 50);
                    _str = scr51_String("interact_pizza_1");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    scrSfx(soundOtherPickup, 50);
                    _str = scr51_String("interact_pizza_2");
                    arg0.saveState[0] = 2;
                }
                else if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_pizza_3");
                }
                
                break;
            
            case o51_LanilaBaker:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_lanila_1");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_lanila_2");
                    arg0.saveState[0] = 2;
                }
                else if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_lanila_3");
                    arg0.saveState[0] = 3;
                }
                else if (arg0.saveState[0] == 3)
                {
                    _str = scr51_String("interact_lanila_4");
                }
                
                break;
            
            case o51_TrashCanLanila:
                _str = scr51_String("interact_lanila_trash");
                break;
            
            case o51_EsterWater:
                _str = scr51_String("interact_water_bottles");
                break;
            
            case o51_TrashCanEster:
                _str = scr51_String("interact_ester_trash");
                break;
            
            case o51_PaperTray:
                _str = scr51_String("interact_paper_tray");
                break;
            
            case o51_BookshelfEster:
                _str = scr51_String("interact_ester_shelf");
                break;
            
            case o51_LX3_Ester1:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_ester_LX3_1");
                else
                    _str = scr51_String("interact_ester_LX3_2");
                
                break;
            
            case o51_EsterForms:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_ester_forms_1");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_ester_forms_2");
                    arg0.saveState[0] = 2;
                }
                else
                {
                    _str = scr51_String("interact_ester_forms_2");
                }
                
                break;
            
            case o51_EsterMacWorking:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_ester_1");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_ester_2");
                    arg0.saveState[0] = 0;
                }
                
                break;
            
            case o51_PictureGranma:
                _str = scr51_String("interact_pic_grandma");
                break;
            
            case o51_TrashCanNorth:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_shayn_trash_1");
                else if (arg0.saveState[0] == 1)
                    _str = scr51_String("interact_shayn_trash_2");
                
                break;
            
            case o51_NorthPaper:
                _str = scr51_String("interact_shayn_paper");
                break;
            
            case o51_LX3_North:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_shayn_LX3_1");
                else
                    _str = scr51_String("interact_shayn_LX3_2");
                
                break;
            
            case o51_ShaynNorth:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_shayn_1");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_shayn_2");
                    arg0.saveState[0] = 2;
                }
                else if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_shayn_3");
                    arg0.saveState[0] = 3;
                    
                    with (o51_TrashCanNorth)
                        saveState[0] = 1;
                    
                    with (o51_NorthScript)
                        saveState[1] = 1;
                }
                else if (arg0.saveState[0] == 3)
                {
                    _str = scr51_String("interact_shayn_4");
                    arg0.saveState[0] = 4;
                }
                else if (arg0.saveState[0] >= 4)
                {
                    _str = scr51_String("interact_shayn_5");
                }
                
                break;
            
            case o51_NorthScript:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_shayn_script_1");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_shayn_script_2");
                    arg0.saveState[0] = 2;
                }
                else if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_shayn_script_3");
                }
                
                break;
            
            case o51_JoyZone:
                _str = scr51_String("interact_joy_zone");
                break;
            
            case o51_TrashCanJoy:
                _str = scr51_String("interact_joy_trash");
                break;
            
            case o51_CrumpledPaper:
                _str = scr51_String("interact_crumpled");
                break;
            
            case o51_TossedPaper:
                _str = scr51_String("interact_tossed");
                break;
            
            case o51_BreathMints:
                _str = scr51_String("interact_mints");
                break;
            
            case o51_Cassettes:
                _str = scr51_String("interact_cassettes");
                break;
            
            case o51_PictureLoungewear:
                _str = scr51_String("interact_pic_lounge");
                break;
            
            case o51_LX3_Joy:
                _str = scr51_String("interact_joy_LX3");
                break;
            
            case o51_CassettePlayer:
                _str = scr51_String("interact_cassette_player");
                break;
            
            case o51_Headphones:
                _str = scr51_String("interact_headphones");
                break;
            
            case o51_JoyPaperStack:
                _str = scr51_String("interact_joy_stack");
                break;
            
            case o51_JoyPaper1:
                _str = scr51_String("interact_joy_paper1");
                break;
            
            case o51_JoyPaper2:
                _str = scr51_String("interact_joy_paper2");
                break;
            
            case o51_JoyPaper3:
                _str = scr51_String("interact_joy_paper3");
                break;
            
            case o51_JoyAkebi:
                if (arg0.saveState[0] <= 1)
                {
                    _str = scr51_String("interact_joy_1");
                    arg0.saveState[0] = 1;
                    
                    with (o51_Wallet)
                        saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_joy_2");
                }
                else if (arg0.saveState[0] == 3)
                {
                    _str = scr51_String("interact_joy_3");
                }
                
                break;
            
            case o51_PictureLittleBuddies:
                _str = scr51_String("interact_pic_buddies");
                break;
            
            case o51_LX3_Val:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_delia_LX3_1");
                else if (arg0.saveState[0] == 1)
                    _str = scr51_String("interact_delia_LX3_2");
                
                break;
            
            case o51_ValPace:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_delia_1");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_delia_2");
                    arg0.saveState[0] = 2;
                }
                else if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_delia_3");
                    arg0.saveState[0] = 0;
                }
                
                break;
            
            case o51_LX3_Jordan:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_jordan_LX3_1");
                else if (arg0.saveState[0] == 1)
                    _str = scr51_String("interact_jordan_LX3_2");
                
                break;
            
            case o51_JordanAkebi:
                var _hasDisk = false;
                
                with (o51_Player)
                {
                    if (saveState[2] == 3)
                        _hasDisk = true;
                }
                
                var _spinzerHere = false;
                
                with (o51_IanSpinzer)
                {
                    if (scrOnScreen())
                        _spinzerHere = true;
                }
                
                if (_spinzerHere)
                {
                    _str = scr51_String("interact_jordan_1");
                    arg0.saveState[0] = 0;
                }
                else if (_hasDisk)
                {
                    _str = scr51_String("interact_jordan_2");
                    arg0.saveState[0] = 0;
                }
                else if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_jordan_3");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_jordan_4");
                    arg0.saveState[0] = 2;
                }
                else if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_jordan_5");
                    arg0.saveState[0] = 3;
                    
                    with (o51_LX3_Jordan)
                        saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 3)
                {
                    _str = scr51_String("interact_jordan_6");
                }
                
                break;
            
            case o51_SpinzerWall:
                _str = scr51_String("interact_spinz_wall");
                break;
            
            case o51_PushPins:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_pins_1");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_pins_2");
                    arg0.saveState[0] = 2;
                }
                else if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_pins_3");
                    arg0.saveState[0] = 3;
                }
                else if (arg0.saveState[0] == 3)
                {
                    _str = scr51_String("interact_pins_4");
                }
                
                break;
            
            case o51_TrashCanBola:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_bola_trash_1");
                else if (arg0.saveState[0] == 1)
                    _str = scr51_String("interact_bola_trash_2");
                else if (arg0.saveState[0] == 2)
                    _str = scr51_String("interact_bola_trash_3");
                
                break;
            
            case o51_Grasshopper:
                _str = scr51_String("interact_grasshopper");
                break;
            
            case o51_BeanbagChair:
                _str = scr51_String("interact_beanbag");
                break;
            
            case o51_CatTower:
                _str = scr51_String("interact_cat_tower");
                break;
            
            case o51_MeetingRoomShelf:
                _str = scr51_String("interact_meeting_shelf");
                break;
            
            case o51_PrototypeTable:
                _str = scr51_String("interact_proto_table");
                break;
            
            case o51_Ball:
                _str = scr51_String("interact_a_ball");
                break;
            
            case o51_BasketToys:
                _str = scr51_String("interact_toys");
                break;
            
            case o51_BasketBlindfolds:
                _str = scr51_String("interact_blindfolds");
                break;
            
            case o51_PartyTable2:
                _str = scr51_String("interact_tablecloth");
                break;
            
            case o51_WhiteBoardGames:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_whiteboard_1");
                    arg0.saveState[0] = 1;
                }
                else
                {
                    _str = scr51_String("interact_whiteboard_2");
                    arg0.saveState[0] = 0;
                }
                
                break;
            
            case o51_WhiteBoardLife:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_whiteboard2_1");
                    arg0.saveState[0] = 1;
                }
                else
                {
                    _str = scr51_String("interact_whiteboard2_2");
                    arg0.saveState[0] = 0;
                }
                
                break;
            
            case o51_ThorsonPaper:
                _str = scr51_String("interact_thor_paper");
                break;
            
            case o51_ThorsonPaperRange:
                _str = scr51_String("interact_thor_paper");
                break;
            
            case o51_Toothpicks:
                _str = scr51_String("interact_toothpicks");
                break;
            
            case o51_RackGear:
                _str = scr51_String("interact_rack_gear");
                break;
            
            case o51_WallRecord:
                _str = scr51_String("interact_wall_record");
                break;
            
            case o51_JeweledEgg:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_jewel_egg_1");
                    arg0.saveState[0] = 1;
                }
                else
                {
                    _str = scr51_String("interact_jewel_egg_2");
                    arg0.saveState[0] = 0;
                }
                
                break;
            
            case o51_ThorsonPetter:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_thor");
                
                break;
            
            case o51_LX3_Audio:
                _str = scr51_String("interact_L3_audio");
                break;
            
            case o51_MusicDisk:
                _str = scr51_String("interact_music_disk");
                break;
            
            case o51_AudioCabinet:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_audio_cab_1");
                    arg0.saveState[0] = 1;
                }
                else
                {
                    _str = scr51_String("interact_audio_cab_2");
                    arg0.saveState[0] = 0;
                }
                
                break;
            
            case o51_JoyAkebiWorking:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_joy_audio_1");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_joy_audio_2");
                    arg0.saveState[0] = 2;
                }
                else if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_joy_audio_3");
                    arg0.saveState[0] = 3;
                }
                else if (arg0.saveState[0] == 3)
                {
                    _str = scr51_String("interact_joy_audio_4");
                    arg0.saveState[0] = 4;
                }
                else if (arg0.saveState[0] == 4)
                {
                    _str = scr51_String("interact_joy_audio_5");
                    arg0.saveState[0] = 5;
                }
                else if (arg0.saveState[0] == 5)
                {
                    _str = scr51_String("interact_joy_audio_6");
                    arg0.saveState[0] = 4;
                }
                
                break;
            
            case o51_LX3_Chun:
            case o51_LX3_ChunRange:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_chun_L3_1");
                else
                    _str = scr51_String("interact_chun_L3_2");
                
                break;
            
            case o51_PictureOlivia:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_pic_oliv");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_pic_oliv_2");
                    arg0.saveState[0] = 0;
                }
                
                break;
            
            case o51_ChunPaper:
            case o51_ChunPaperRange:
                _str = scr51_String("interact_chun_paper");
                break;
            
            case o51_ChunPaper2:
                _str = scr51_String("interact_chun_paper2");
                break;
            
            case o51_ChunWindow:
                _str = scr51_String("interact_chun_window");
                break;
            
            case o51_TrashCanChun:
                _str = scr51_String("interact_chun_trash");
                break;
            
            case o51_BenediktChunWorking:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_chun_office_1");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_chun_office_2");
                    arg0.saveState[0] = 0;
                    
                    with (o51_LX3_Milk)
                        saveState[1] = 1;
                }
                else if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_chun_office_3");
                    arg0.saveState[0] = 3;
                }
                else if (arg0.saveState[0] == 3)
                {
                    _str = scr51_String("interact_chun_office_4");
                    arg0.saveState[0] = 4;
                }
                else if (arg0.saveState[0] == 4)
                {
                    _str = scr51_String("interact_chun_office_5");
                    arg0.saveState[0] = 2;
                }
                
                break;
            
            case o51_SpinzerPaper:
            case o51_SpinzerPaperRange:
                _str = scr51_String("interact_spinz_paper");
                break;
            
            case o51_PictureMedal:
                _str = scr51_String("interact_medal");
                break;
            
            case o51_OldSword:
                _str = scr51_String("interact_sword");
                break;
            
            case o51_SpinzerLadder:
                _str = scr51_String("interact_spinz_ladder");
                break;
            
            case o51_ClothingRack:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_clothing_rack_1");
                    arg0.saveState[0] = 1;
                }
                else
                {
                    _str = scr51_String("interact_clothing_rack_2");
                    arg0.saveState[0] = 0;
                }
                
                break;
            
            case o51_SpinzerCabinet:
                _str = scr51_String("interact_spinz_cab");
                break;
            
            case o51_SpinzerInnerWindow:
                _str = scr51_String("interact_spinz_window");
                break;
            
            case o51_AncientGame1:
                _str = scr51_String("interact_old_game_1");
                break;
            
            case o51_AncientGame2:
                _str = scr51_String("interact_old_game_2");
                break;
            
            case o51_AncientGame3:
                _str = scr51_String("interact_old_game_3");
                break;
            
            case o51_AncientGame4:
                _str = scr51_String("interact_old_game_4");
                break;
            
            case o51_AncientGame5:
                _str = scr51_String("interact_old_game_5");
                break;
            
            case o51_VideoGame1:
                _str = scr51_String("interact_video_game_1");
                break;
            
            case o51_VideoGame2:
                _str = scr51_String("interact_video_game_2");
                break;
            
            case o51_Pinball:
                _str = scr51_String("interact_pinball");
                break;
            
            case o51_GameShelf:
                _str = scr51_String("interact_game_shelf");
                break;
            
            case o51_GameTable:
                _str = scr51_String("interact_game_table");
                break;
            
            case o51_Carrom:
                _str = scr51_String("interact_table_game_1");
                break;
            
            case o51_PoolTable:
                _str = scr51_String("interact_table_game_2");
                break;
            
            case o51_PuttingGreen:
                _str = scr51_String("interact_putting_green");
                break;
            
            case o51_Chessboard:
                _str = scr51_String("interact_chess");
                break;
            
            case o51_WinstonPlacard:
                _str = scr51_String("interact_plaque_1");
                break;
            
            case o51_TaoPlacard:
                _str = scr51_String("interact_plaque_2");
                break;
            
            case o51_PicturePlaneCrash:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_pic_crash");
                
                break;
            
            case o51_Box_CyberOwls:
                if (arg0.saveState[0] == 0)
                    scrSfx(soundOpen, 50);
                
                _str = scr51_String("interact_box_owls");
                arg0.saveState[0] = 1;
                break;
            
            case o51_Box_Comics2:
                if (arg0.saveState[0] == 0)
                    scrSfx(soundOpen, 50);
                
                if (arg0.saveState[0] == 0 || arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_box_comics");
                    arg0.saveState[0] = 2;
                }
                else
                {
                    _str = scr51_String("interact_box_comics_2");
                    arg0.saveState[0] = 1;
                }
                
                break;
            
            case o51_WinstonLetter:
            case o51_WinstonLetterRange:
                _str = scr51_String("interact_winston_letter");
                break;
            
            case o51_WinstonNemuru:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_winston_1");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_winston_2");
                    arg0.saveState[0] = 2;
                }
                else if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_winston_3");
                    arg0.saveState[0] = 3;
                }
                else if (arg0.saveState[0] == 3)
                {
                    _str = scr51_String("interact_winston_4");
                    arg0.saveState[0] = 0;
                }
                
                break;
            
            case o51_TaoTalk:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_tao_1");
                    arg0.saveState[0] = 1;
                }
                else if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_tao_2");
                    arg0.saveState[0] = 2;
                }
                else if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_tao_3");
                    arg0.saveState[0] = 3;
                }
                else if (arg0.saveState[0] == 3)
                {
                    _str = scr51_String("interact_tao_4");
                    arg0.saveState[0] = 4;
                }
                else if (arg0.saveState[0] == 4)
                {
                    _str = scr51_String("interact_tao_5");
                    arg0.saveState[0] = 5;
                }
                else if (arg0.saveState[0] == 5)
                {
                    _str = scr51_String("interact_tao_6");
                }
                
                break;
            
            case o51_TaoFiddle:
                _str = scr51_String("interact_fiddle");
                break;
            
            case o51_ChiffonBola:
                _str = scr51_String("interact_bola_1");
                arg0.saveState[0] = 1;
                break;
            
            case o51_GarbageBagGeneric:
                _str = scr51_String("interact_garbage");
                break;
            
            case o51_GarbageBagBola:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_garbage_b1");
                    arg0.saveState[0] = 1;
                }
                else
                {
                    _str = scr51_String("interact_garbage_b2");
                }
                
                break;
            
            case o51_Helicopter:
                if (arg0.saveState[0] == 0)
                    _str = scr51_String("interact_heli_1");
                else if (arg0.saveState[0] == 1)
                    _str = scr51_String("interact_heli_2");
                else if (arg0.saveState[0] == 2)
                    _str = scr51_String("interact_heli_3");
                
                break;
            
            case o51_MetalDoor2:
                scrSfx(soundLocked, 50);
                _str = scr51_String("interact_metal_door_3");
                break;
            
            case o51_Capsule:
                if (arg0.saveState[0] == 0)
                {
                    _str = scr51_String("interact_capsule_1");
                    
                    with (o51_Capsule)
                        saveState[0] = 1;
                    
                    break;
                }
                
                if (arg0.saveState[0] == 1)
                {
                    _str = scr51_String("interact_capsule_2");
                    
                    with (o51_Capsule)
                        saveState[0] = 2;
                    
                    break;
                }
                
                if (arg0.saveState[0] == 2)
                {
                    _str = scr51_String("interact_capsule_3");
                    
                    with (o51_Capsule)
                        saveState[0] = 0;
                }
        }
        
        if (scr51_String("quote_start") == "'")
        {
            _str = string_replace_all(_str, "*", "\"");
        }
        else
        {
            _str = string_replace(_str, "*", scr51_String("quote_start"));
            _str = string_replace(_str, "*", scr51_String("quote_end"));
        }
        
        var _text = scrDrawTextBoxSplit(_str);
        
        if (verify(o51_Player) && o51_Player.y <= (camera_get_view_y(view_get_camera(0)) + 96))
        {
            with (_text)
                yoff = 112;
        }
        
        if (arg0.object_index == o51_TaoTalk)
        {
            with (_text)
                yoff = 112;
        }
    }
    
    if (arg0.hasSpecialBehavior)
    {
        waiting = true;
        
        with (arg0)
            event_user(0);
    }
    
    return true;
}
