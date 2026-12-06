function scr07_DoMap(arg0 = false)
{
    var _camera = view_get_camera(0);
    var _layer = -1;
    var _sh = 216;
    __view_moved = false;
    
    if (__step < 23)
    {
        trace("scr07_DoMap A", arg0, __step, __pos);
        __step++;
        
        if (__step == 23)
        {
            __view_moved = true;
            camera_set_view_pos(_camera, __pos[0] * 384, __pos[1] * _sh);
        }
        
        exit;
    }
    
    if (arg0)
    {
        trace("scr07_DoMap B", arg0, __step, __pos);
        
        switch (__step - o07__Game.mapDrawRoomId)
        {
            case 23:
                __pos = [0, 0];
                __step = 0;
                o07__Game.state = UnknownEnum.Value_0;
                return false;
        }
        
        __step++;
        gc_collect();
        exit;
    }
    
    if (keyboard_check_pressed(vk_left))
    {
        __pos[0] = max(__pos[0] - 1, 0);
        __view_moved = true;
    }
    
    if (keyboard_check_pressed(vk_right))
    {
        __pos[0] = min(__pos[0] + 1, floor((room_width / 384) - 1));
        __view_moved = true;
    }
    
    if (keyboard_check_pressed(vk_up))
    {
        __pos[1] = max(__pos[1] - 1, 0);
        __view_moved = true;
    }
    
    if (keyboard_check_pressed(vk_down))
    {
        __pos[1] = min(__pos[1] + 1, ceil((room_height / _sh) - 1));
        __view_moved = true;
    }
    
    camera_set_view_pos(_camera, __pos[0] * 384, __pos[1] * _sh);
    
    if ((__step % 2) == 0)
        __view_moved = true;
    
    if (__view_moved)
    {
        scr07_AutoTile(floor((__pos[0] * 384) / 16), floor((__pos[1] * _sh) / 16), 24, 14);
        _layer = layer_get_id_at_depth(200002);
        trace(_layer, 200002);
        
        if (array_length(_layer) > 0 && layer_exists(_layer[0]))
            layer_set_visible(_layer[0], true);
        
        gpu_set_fog(true, c_black, 0, 1);
        
        if ((__step % 2) == 1)
        {
            gpu_set_fog(false, c_black, 0, 1);
            _layer = layer_get_id_at_depth(200002);
            trace(_layer, 200002);
            
            if (array_length(_layer) > 0 && layer_exists(_layer[0]))
                layer_set_visible(_layer[0], false);
        }
        
        __step++;
    }
    else
    {
        gpu_set_fog(false, c_black, 0, 1);
    }
    
    o07__Game.mapDrawRoomId = __step;
}

enum UnknownEnum
{
    Value_0
}
