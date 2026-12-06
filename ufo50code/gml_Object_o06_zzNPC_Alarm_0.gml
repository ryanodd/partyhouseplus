for (var i = 0; i < 15; i++)
{
    if (o06__Game.npcRescue[i] == npc_id)
    {
        instance_destroy();
        exit;
    }
}

var _textbox_width = (global.g06_tw / 8) - 4;

switch (npc_id)
{
    case "greeter":
        str = scrStringSplit("dialog_greeter", _textbox_width, 3);
        break;
    
    case "temple_outside":
        str = scrStringSplit("dialog_temple_outside", _textbox_width, 3);
        break;
    
    case "hop_across":
        str = scrStringSplit("dialog_hop_across", _textbox_width, 3);
        break;
    
    case "go_east":
        str = scrStringSplit("dialog_go_east", _textbox_width, 3);
        break;
    
    case "this_pit":
        str = scrStringSplit("dialog_this_pit", _textbox_width, 3);
        break;
    
    case "many_holes":
        str = scrStringSplit("dialog_many_holes", _textbox_width, 3);
        break;
    
    case "that_island":
        str = scrStringSplit("dialog_that_island", _textbox_width, 3);
        break;
    
    case "beach_ball":
        str = scrStringSplit("dialog_beach_ball", _textbox_width, 3);
        break;
    
    case "leave_town":
        str = scrStringSplit("dialog_leave_town", _textbox_width, 3);
        break;
    
    case "be_wary":
        str = scrStringSplit("dialog_be_wary", _textbox_width, 3);
        break;
    
    case "path_ahead":
        str = scrStringSplit("dialog_path_ahead", _textbox_width, 3);
        break;
    
    case "unless":
        str = scrStringSplit("dialog_unless", _textbox_width, 3);
        break;
    
    case "the_oasis":
        str = scrStringSplit("dialog_the_oasis", _textbox_width, 3);
        break;
    
    case "meditating":
        str = scrStringSplit("dialog_meditating_1", _textbox_width, 3);
        var _str2 = scrStringSplit("dialog_meditating_2", _textbox_width, 3);
        array_copy(str, 3, _str2, 0, 3);
        break;
    
    case "village_east":
        str = scrStringSplit("dialog_village_east", _textbox_width, 3);
        break;
    
    case "village_north":
        str = scrStringSplit("dialog_village_north", _textbox_width, 3);
        break;
    
    case "village_south":
        str = scrStringSplit("dialog_village_south_1", _textbox_width, 3);
        var _str2 = scrStringSplit("dialog_village_south_2", _textbox_width, 3);
        array_copy(str, 3, _str2, 0, 3);
        break;
    
    case "village_center":
        str = scrStringSplit("dialog_village_center_1", _textbox_width, 3);
        var _str2;
        
        if (!o06__Game.golfSandRoll)
            _str2 = scrStringSplit("dialog_village_center_2A", _textbox_width, 3);
        else
            _str2 = scrStringSplit("dialog_village_center_2B", _textbox_width, 3);
        
        array_copy(str, 3, _str2, 0, 3);
        break;
    
    case "monk":
        str = scrStringSplit("dialog_monk_1", _textbox_width, 3);
        var _str2 = scrStringSplit("dialog_monk_2", _textbox_width, 3);
        array_copy(str, 3, _str2, 0, 3);
        break;
    
    case "wise_ball":
        if (o06__Game.golfBrake)
            str = scrStringSplit("dialog_wise_ball_1", _textbox_width, 3);
        else
            str = scrStringSplit("dialog_wise_ball_2", _textbox_width, 3);
        
        portraitFrame = 1;
        break;
    
    case "im_lost":
        str = scrStringSplit("dialog_im_lost", _textbox_width, 3);
        canBeRescued = true;
        break;
    
    case "temple_north":
        str = scrStringSplit("dialog_temple_north", _textbox_width, 3);
        canBeRescued = true;
        break;
    
    case "lake_center":
        str = scrStringSplit("dialog_lake_center", _textbox_width, 3);
        canBeRescued = true;
        break;
    
    case "sandman":
        str = scrStringSplit("dialog_sandman", _textbox_width, 3);
        canBeRescued = true;
        break;
    
    case "temple_east":
        str = scrStringSplit("dialog_temple_east_1", _textbox_width, 3);
        var _str2 = scrStringSplit("dialog_temple_east_2", _textbox_width, 3);
        array_copy(str, 3, _str2, 0, 3);
        canBeRescued = true;
        break;
    
    case "desert_cave":
        str = scrStringSplit("dialog_desert_cave_1", _textbox_width, 3);
        var _str2 = scrStringSplit("dialog_desert_cave_2", _textbox_width, 3);
        array_copy(str, 3, _str2, 0, 3);
        canBeRescued = true;
        break;
    
    case "water_cave":
        str = scrStringSplit("dialog_water_cave_1", _textbox_width, 3);
        var _str2 = scrStringSplit("dialog_water_cave_2", _textbox_width, 3);
        array_copy(str, 3, _str2, 0, 3);
        canBeRescued = true;
        break;
    
    case "water_save_cave":
        str = scrStringSplit("dialog_water_save_cave_1", _textbox_width, 3);
        var _str2 = scrStringSplit("dialog_water_save_cave_2", _textbox_width, 3);
        array_copy(str, 3, _str2, 0, 3);
        canBeRescued = true;
        break;
    
    case "human_elder":
        visible = false;
        str = scrStringSplit("dialog_human_elder_1", _textbox_width, 3);
        var _str2 = scrStringSplit("dialog_human_elder_2", _textbox_width, 3);
        var _str3 = scrStringSplit("dialog_human_elder_3", _textbox_width, 3);
        array_copy(str, 3, _str2, 0, 3);
        array_copy(str, 6, _str3, 0, 3);
        portraitFrame = 6;
        break;
    
    case "human_guard_1":
        str = scrStringSplit("dialog_human_guard_1", _textbox_width, 3);
        visible = false;
        portraitFrame = 12;
        break;
    
    case "human_guard_2":
        str = scrStringSplit("dialog_human_guard_2", _textbox_width, 3);
        visible = false;
        portraitFrame = 8;
        break;
    
    case "human_woman_1":
        str = scrStringSplit("dialog_human_woman_1", _textbox_width, 3);
        visible = false;
        portraitFrame = 11;
        break;
    
    case "human_woman_2":
        str = scrStringSplit("dialog_human_woman_2", _textbox_width, 3);
        visible = false;
        portraitFrame = 9;
        break;
    
    case "human_shack_1":
        visible = false;
        str = scrStringSplit("dialog_human_shack_1", _textbox_width, 3);
        var _str2 = scrStringSplit("dialog_human_shack_2", _textbox_width, 3);
        array_copy(str, 3, _str2, 0, 3);
        portraitFrame = 7;
        break;
    
    case "human_shack_2":
        str = scrStringSplit("dialog_human_shack_3", _textbox_width, 3);
        visible = false;
        portraitFrame = 7;
        break;
    
    case "human_child_1":
        str = scrStringSplit("dialog_human_child_1", _textbox_width, 3);
        visible = false;
        portraitFrame = 10;
        break;
        break;
    
    default:
        str[0] = "";
        str[1] = string(npc_id);
        str[2] = "";
        break;
}

if (canBeRescued)
{
    image_index = 1;
    portraitFrame = 2;
}
