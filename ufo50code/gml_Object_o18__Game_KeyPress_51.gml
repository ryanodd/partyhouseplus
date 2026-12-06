exit;

for (j = 0; j < 12; j++)
{
    for (i = 0; i < 16; i++)
    {
        mapUndo[i + (j * 16)] = 5;
        obj = instance_position(camera_get_view_x(view_get_camera(0)) + 120 + (i * 16), camera_get_view_y(view_get_camera(0)) + 24 + (j * 16), o18__Block);
        
        if (verify(obj))
            mapUndo[i + (j * 16)] = obj.color * obj.val;
        
        obj = instance_position(camera_get_view_x(view_get_camera(0)) + 120 + (i * 16), camera_get_view_y(view_get_camera(0)) + 24 + (j * 16), o18_Player);
        
        if (verify(obj))
            mapUndo[i + (j * 16)] = 9;
        
        obj = instance_position(camera_get_view_x(view_get_camera(0)) + 120 + (i * 16), camera_get_view_y(view_get_camera(0)) + 24 + (j * 16), o18_Frog);
        
        if (verify(obj))
            mapUndo[i + (j * 16)] = 11;
    }
}
