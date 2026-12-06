function scr35_DrawStatusUI()
{
    var _k = 0;
    
    if (ds_map_find_value(myInventory, "ACCESSORY") != -1 && !instance_exists(o35__Enemy))
    {
        var _traits = scr35_EquipmentTraits(ds_map_find_value(myInventory, "ACCESSORY"));
        draw_set_color(global.palette[2 + ((current_time div 160) % 2)]);
        var _l = string_line_breaks(_traits[0], 7, 2);
        
        if (_l[1] != "")
        {
            draw_text_ext(camera_get_view_x(view_get_camera(0)) + 324, (camera_get_view_y(view_get_camera(0)) + 216) - 24 - (8 * _k), _l[1], 8, 16);
            _k++;
        }
        
        draw_text_ext(camera_get_view_x(view_get_camera(0)) + 324, (camera_get_view_y(view_get_camera(0)) + 216) - 24 - (8 * _k), _l[0], 8, 16);
        _k++;
        draw_set_color(global.palette[0]);
    }
    
    if (shieldUnbreakable && (_k + ((instance_number(o35__Enemy) - 3) * 3)) <= 7)
    {
        draw_text(camera_get_view_x(view_get_camera(0)) + 324, (camera_get_view_y(view_get_camera(0)) + 216) - 24 - (8 * _k), scrString("status_sturdy"));
        _k++;
    }
    
    if (hasInitiative && (_k + ((instance_number(o35__Enemy) - 3) * 3)) <= 7)
    {
        draw_text(camera_get_view_x(view_get_camera(0)) + 324, (camera_get_view_y(view_get_camera(0)) + 216) - 24 - (8 * _k), scrString("status_initiative"));
        _k++;
    }
    
    if (isShielded > 0 && (_k + ((instance_number(o35__Enemy) - 3) * 3)) <= 7)
    {
        draw_text(camera_get_view_x(view_get_camera(0)) + 324, (camera_get_view_y(view_get_camera(0)) + 216) - 24 - (8 * _k), scrString("status_shield"));
        _k++;
    }
    
    if (isHasted > 0 && (_k + ((instance_number(o35__Enemy) - 3) * 3)) <= 7)
    {
        draw_text(camera_get_view_x(view_get_camera(0)) + 324, (camera_get_view_y(view_get_camera(0)) + 216) - 24 - (8 * _k), scrString("status_haste"));
        _k++;
    }
    
    if (isPoisoned > 0 && (_k + ((instance_number(o35__Enemy) - 3) * 3)) <= 7)
    {
        draw_text(camera_get_view_x(view_get_camera(0)) + 324, (camera_get_view_y(view_get_camera(0)) + 216) - 24 - (8 * _k), scrString("status_poison"));
        _k++;
    }
    
    if (isPowerful > 0 && (_k + ((instance_number(o35__Enemy) - 3) * 3)) <= 7)
    {
        draw_text(camera_get_view_x(view_get_camera(0)) + 324, (camera_get_view_y(view_get_camera(0)) + 216) - 24 - (8 * _k), scrString("status_power"));
        _k++;
    }
    
    if (isBurning > 0 && (_k + ((instance_number(o35__Enemy) - 3) * 3)) <= 7)
    {
        draw_text(camera_get_view_x(view_get_camera(0)) + 324, (camera_get_view_y(view_get_camera(0)) + 216) - 24 - (8 * _k), scrString("status_burn"));
        _k++;
    }
    
    if (isStone > 0 && (_k + ((instance_number(o35__Enemy) - 3) * 3)) <= 7)
    {
        draw_text(camera_get_view_x(view_get_camera(0)) + 324, (camera_get_view_y(view_get_camera(0)) + 216) - 24 - (8 * _k), scrString("status_stone"));
        _k++;
    }
    
    if (isFlying > 0 && (_k + ((instance_number(o35__Enemy) - 3) * 3)) <= 7)
    {
        draw_text(camera_get_view_x(view_get_camera(0)) + 324, (camera_get_view_y(view_get_camera(0)) + 216) - 24 - (8 * _k), scrString("status_fly"));
        _k++;
    }
    
    if (isInvisible > 0 && (_k + ((instance_number(o35__Enemy) - 3) * 3)) <= 7)
    {
        draw_text(camera_get_view_x(view_get_camera(0)) + 324, (camera_get_view_y(view_get_camera(0)) + 216) - 24 - (8 * _k), scrString("status_invis"));
        _k++;
    }
    
    if (isSilenced > 0 && (_k + ((instance_number(o35__Enemy) - 3) * 3)) <= 7)
    {
        draw_text(camera_get_view_x(view_get_camera(0)) + 324, (camera_get_view_y(view_get_camera(0)) + 216) - 24 - (8 * _k), scrString("status_silence"));
        _k++;
    }
    
    if (isSlimed > 0 && (_k + ((instance_number(o35__Enemy) - 3) * 3)) <= 7)
    {
        draw_text(camera_get_view_x(view_get_camera(0)) + 324, (camera_get_view_y(view_get_camera(0)) + 216) - 24 - (8 * _k), scrString("status_slimed"));
        _k++;
    }
}
