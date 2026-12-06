var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));

for (var j = 0; j < 12; j++)
{
    for (var i = 0; i < 16; i++)
    {
        var _node = i + (j * 16);
        mapOrig[_node] = EDIT_EMPTY;
        obj = instance_position(_xv + 120 + (i * 16), _yv + 24 + (j * 16), o18__Block);
        
        if (verify(obj))
        {
            var _n = obj.color * obj.val;
            
            if (_n == 0)
                mapOrig[_node] = EDIT_STAR_BLOCK;
            else if (_n == 1)
                mapOrig[_node] = EDIT_BLOCK_R1;
            else if (_n == 2)
                mapOrig[_node] = EDIT_BLOCK_R2;
            else if (_n == 3)
                mapOrig[_node] = EDIT_BLOCK_R3;
            else if (_n == 4)
                mapOrig[_node] = EDIT_BLOCK_R4;
            else if (_n == 10)
                mapOrig[_node] = EDIT_BLOCK_BL1;
            else if (_n == 20)
                mapOrig[_node] = EDIT_BLOCK_BL2;
            else if (_n == 30)
                mapOrig[_node] = EDIT_BLOCK_BL3;
            else if (_n == 40)
                mapOrig[_node] = EDIT_BLOCK_BL4;
            else if (_n == -5)
                mapOrig[_node] = EDIT_BLOCK_5;
            else if (_n == -2)
                mapOrig[_node] = EDIT_BLOCK_BK1;
            else if (_n == -4)
                mapOrig[_node] = EDIT_BLOCK_BK2;
            else if (_n == -6)
                mapOrig[_node] = EDIT_BLOCK_BK3;
            else if (_n == -8)
                mapOrig[_node] = EDIT_BLOCK_BK4;
        }
        
        obj = instance_position(_xv + 120 + (i * 16), _yv + 24 + (j * 16), o18_Player);
        
        if (verify(obj))
            mapOrig[_node] = EDIT_PLAYER;
        
        obj = instance_position(_xv + 120 + (i * 16), _yv + 24 + (j * 16), o18_Frog);
        
        if (verify(obj))
            mapOrig[_node] = EDIT_FROG;
    }
}
