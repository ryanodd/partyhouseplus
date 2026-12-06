if (currLevel == 0)
    exit;

var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));

for (var j = 0; j < 12; j++)
{
    for (var i = 0; i < 16; i++)
    {
        var _node = i + (j * 16);
        var _x = _xv + 120 + (i * 16);
        var _y = _yv + 24 + (j * 16);
        mapUndoTemp[_node] = 5;
        obj = instance_position(_x, _y, o18__Block);
        
        if (verify(obj))
            mapUndoTemp[_node] = obj.color * obj.val;
        
        obj = instance_position(_x, _y, o18_Player);
        
        if (verify(obj))
            mapUndoTemp[_node] = 9;
        
        obj = instance_position(_x, _y, o18_Frog);
        
        if (verify(obj))
            mapUndoTemp[_node] = 11;
    }
}

map = array_create(1);

for (var i = 0; i < array_length(mapUndoTemp); i++)
    map[i] = mapUndoTemp[i];

ds_list_add(undoList, map);
