if (percentageReq > 0)
{
    var _percent = scr07_CalculateCompletionPercentage();
    
    if (_percent[2] < percentageReq)
    {
        _message_ok = false;
        stringLoad = "terminal_percentlock";
        spriteOn = s07_TerminalCorrupt;
        exit;
    }
    else
    {
        spriteOn = s07_TerminalOn;
    }
}

switch (terminalID)
{
    case "vainger":
        stringLoad = "terminal_zero";
        
        if (o07__Game.modSlot[2] != 0)
        {
            stringLoad = "game_meta_message_7_1";
            isMetaMessage = true;
        }
        
        break;
    
    case "first terminal":
        stringLoad = "terminal_first";
        break;
    
    case "meta message":
        stringLoad = "game_meta_message_7_2";
        isMetaMessage = true;
        break;
    
    case "second terminal":
        stringLoad = "terminal_second";
        break;
    
    case "camera control":
        stringLoad = "terminal_camera_control";
        break;
    
    case "fire hint":
        stringLoad = "terminal_fire_hint";
        break;
    
    case "temperature":
        stringLoad = "terminal_temperature";
        break;
    
    case "wall hint":
        stringLoad = "terminal_wall_hint";
        break;
    
    case "mission 1":
        stringLoad[0] = "terminal_mission_1_1";
        stringLoad[1] = "terminal_mission_1_2";
        missionNew = 1;
        missionTextID = "mission_armory";
        missionText = scrString(missionTextID);
        mapUpdate = 3;
        mapUpdatePos[0][0] = rm07_GravGuns;
        mapUpdatePos[0][1] = 7;
        mapUpdatePos[0][2] = 3;
        break;
    
    case "zone 1 switch room":
        stringLoad = "terminal_zone1_room_switch";
        break;
    
    case "bottom zone 1 connecting path":
        stringLoad = "terminal_zone1_path_bottom";
        break;
    
    case "armory entrance":
        stringLoad = "terminal_armory_entrance";
        break;
    
    case "armory room terminal":
        stringLoad = "terminal_armory_room";
        break;
    
    case "outside the armory":
        stringLoad = "terminal_armory_outside";
        break;
    
    case "miniboss warning":
        stringLoad = "terminal_miniboss_warning";
        break;
    
    case "blocked teleporter":
        stringLoad = "terminal_teleporter_blocked";
        break;
    
    case "zone 2 entrance":
        stringLoad = "terminal_zone2_entrance";
        break;
    
    case "zone 2 big vertical hallway":
        stringLoad = "terminal_zone2_large_vertical";
        break;
    
    case "stabilizer":
        stringLoad = "terminal_stabilizer";
        break;
    
    case "door level 1":
        stringLoad = "terminal_door_level1";
        break;
    
    case "zone 2 bottom middle room":
        stringLoad = "terminal_zone2_bottom_center";
        break;
    
    case "no grav":
        stringLoad = "terminal_no_grav";
        break;
    
    case "gravlock room 1":
        stringLoad = "terminal_fungal_farm";
        break;
    
    case "level 2 intro":
        stringLoad = "terminal_level2_intro";
        break;
    
    case "bio lower save point":
        stringLoad = "terminal_bio_savepoint_lower";
        break;
    
    case "bio boss right":
        stringLoad = "terminal_bio_boss_right";
        break;
    
    case "big boss left":
        stringLoad = "terminal_bio_boss_left";
        break;
    
    case "zone 1 upper left":
        stringLoad = "terminal_zone1_upper_left";
        break;
    
    case "zone 3 start":
        stringLoad[0] = "terminal_zone3_start_1";
        stringLoad[1] = "terminal_zone3_start_2";
        break;
    
    case "zone 3 tall room":
        stringLoad = "terminal_zone3_room_tall";
        break;
    
    case "hidden wall hint":
        stringLoad = "terminal_hiddenwall_hint";
        break;
    
    case "door level 3":
        stringLoad = "terminal_door_level3";
        break;
    
    case "clones":
        stringLoad = "terminal_clones";
        break;
    
    case "alien artifact 1":
        stringLoad = "terminal_alien_artifact1";
        break;
    
    case "zap shot room":
        stringLoad = "terminal_room_zapshot";
        break;
    
    case "multi mod":
        stringLoad = "terminal_room_multimod";
        break;
    
    case "stabilizer 2":
        stringLoad = "terminal_stabilizer2";
        break;
    
    case "zone 3 crossroads":
        stringLoad = "terminal_zone3_crossroads";
        break;
    
    case "back door hint":
        stringLoad = "terminal_backdoor_hint";
        break;
    
    case "boss hang 1":
        stringLoad[0] = "terminal_boss_hang1";
        stringLoad[1] = "terminal_boss_hang2";
        stringLoad[2] = "terminal_boss_hang3";
        stringLoad[3] = "terminal_boss_hang4";
        break;
    
    case "heat":
        stringLoad = "terminal_heat_override";
        break;
    
    case "keycode room":
        stringLoad[0] = "terminal_keycode_room_1";
        stringLoad[1] = "terminal_keycode_room_2";
        stringLoad[2] = "terminal_keycode_room_3";
        missionNew = 5;
        missionTextID = "mission_zone4";
        missionText = scrString(missionTextID);
        mapUpdate = 3;
        mapUpdatePos[0][0] = rm07_GravGuns;
        mapUpdatePos[0][1] = 4;
        mapUpdatePos[0][2] = 7;
        mapUpdatePos[1][0] = rm07_GravGuns2;
        mapUpdatePos[1][1] = 0;
        mapUpdatePos[1][2] = 3;
        mapUpdatePos[2][0] = rm07_GravGuns2;
        mapUpdatePos[2][1] = 8;
        mapUpdatePos[2][2] = 8;
        mapUpdatePos[3][0] = rm07_GravGuns3;
        mapUpdatePos[3][1] = 3;
        mapUpdatePos[3][2] = 4;
        break;
    
    case "kill bosses mission":
        stringLoad = "terminal_mission_boss_hunt";
        missionNew = 10;
        missionTextID = "mission_traitor";
        missionText = scrString(missionTextID);
        break;
    
    case "zone 4 1":
        stringLoad = "terminal_zone4_1";
        break;
    
    case "zone 4 2":
        stringLoad = "terminal_zone4_2";
        break;
    
    case "zone 4 3":
        stringLoad = "terminal_zone4_3";
        break;
    
    case "zone 4 4":
        stringLoad[0] = "terminal_zone4_4";
        stringLoad[1] = "terminal_zone4_5";
        stringLoad[2] = "terminal_zone4_6";
        break;
    
    case "zone 4 5":
        stringLoad = "terminal_zone4_5";
        break;
    
    case "zone 4 6":
        stringLoad = "terminal_zone4_6";
        break;
    
    case "clearance grant 1":
        stringLoad = "security_1";
        accessGrant = 1;
        break;
    
    case "clearance grant 2":
        stringLoad = "security_2";
        accessGrant = 2;
        break;
    
    case "clearance grant 3":
        stringLoad = "security_3";
        accessGrant = 3;
        break;
    
    case "clearance grant 4":
        stringLoad = "security_4";
        accessGrant = 4;
        break;
    
    default:
        scrDrawTextSplitStringEx("YOU SHOULD NOT BE READING THIS...", 0);
        break;
}

if (percentageReq > 0)
{
    if (is_array(stringLoad))
        array_insert(stringLoad, 0, "terminal_percentlock_unlocked");
    else
        stringLoad = ["terminal_percentlock_unlocked", stringLoad];
}

if (accessGrant != 0)
{
    spriteOff = s07_TerminalBlue;
    spriteOn = s07_TerminalBlueOn;
}

sprite_index = spriteOff;
