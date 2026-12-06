var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));
event_user(1);

for (var j = 0; j < 12; j++)
{
    for (var i = 0; i < 16; i++)
    {
        var _node = i + (j * 16);
        var _x = _xv + 112 + (i * 16);
        var _y = _yv + 16 + (j * 16);
        var _n;
        
        if (mode == MODE_CUSTOM)
            _n = mapEdit[_node];
        else
            _n = mapOrig[_node];
        
        if (_n == EDIT_PLAYER)
        {
            if (mode == MODE_CUSTOM && editMode == EDIT_MODE_EDIT && (state == GAMESTATE_GOTO_CUSTOM_LEVEL || state == GAMESTATE_CUSTOM_LEVEL_EDIT || state == GAMESTATE_EXIT_CUSTOM_LEVEL))
                instance_create(_x, _y, o18_PlayerEdit);
            else
                instance_create(_x, _y, o18_Player);
        }
        else if (_n == EDIT_BUSH)
        {
            instance_create(_x, _y, o18_Bush);
        }
        else if (_n == EDIT_FLOWERS)
        {
            instance_create(_x, _y, o18_Flowers);
        }
        else if (_n == EDIT_FOUNTAIN)
        {
            instance_create(_x, _y, o18_Fountain);
        }
        else if (_n == EDIT_BLOCK_R1)
        {
            instance_create(_x, _y, o18_BlockRed1);
        }
        else if (_n == EDIT_BLOCK_R2)
        {
            instance_create(_x, _y, o18_BlockRed2);
        }
        else if (_n == EDIT_BLOCK_R3)
        {
            instance_create(_x, _y, o18_BlockRed3);
        }
        else if (_n == EDIT_BLOCK_R4)
        {
            instance_create(_x, _y, o18_BlockRed4);
        }
        else if (_n == EDIT_BLOCK_5)
        {
            instance_create(_x, _y, o18_Block5);
        }
        else if (_n == EDIT_BLOCK_BK1)
        {
            instance_create(_x, _y, o18_BlockBlack1);
        }
        else if (_n == EDIT_BLOCK_BK2)
        {
            instance_create(_x, _y, o18_BlockBlack2);
        }
        else if (_n == EDIT_BLOCK_BK3)
        {
            instance_create(_x, _y, o18_BlockBlack3);
        }
        else if (_n == EDIT_BLOCK_BK4)
        {
            instance_create(_x, _y, o18_BlockBlack4);
        }
        else if (_n == EDIT_BLOCK_BL1)
        {
            instance_create(_x, _y, o18_BlockBlue1);
        }
        else if (_n == EDIT_BLOCK_BL2)
        {
            instance_create(_x, _y, o18_BlockBlue2);
        }
        else if (_n == EDIT_BLOCK_BL3)
        {
            instance_create(_x, _y, o18_BlockBlue3);
        }
        else if (_n == EDIT_BLOCK_BL4)
        {
            instance_create(_x, _y, o18_BlockBlue4);
        }
        else if (_n == EDIT_ROCKS)
        {
            instance_create(_x, _y, o18_Rocks);
        }
        else if (_n == EDIT_ONEWAY_U)
        {
            instance_create(_x, _y, o18_OneWayU);
        }
        else if (_n == EDIT_ONEWAY_D)
        {
            instance_create(_x, _y, o18_OneWayD);
        }
        else if (_n == EDIT_ONEWAY_L)
        {
            instance_create(_x, _y, o18_OneWayL);
        }
        else if (_n == EDIT_ONEWAY_R)
        {
            instance_create(_x, _y, o18_OneWayR);
        }
        else if (_n == EDIT_DOOR)
        {
            instance_create(_x, _y, o18_Door);
        }
        else if (_n == EDIT_SWITCH)
        {
            instance_create(_x, _y, o18_TileSwitch);
        }
        else if (_n == EDIT_FROG)
        {
            instance_create(_x, _y, o18_Frog);
        }
        else if (_n == EDIT_STAR)
        {
            instance_create(_x, _y, o18_TileStar);
        }
        else if (_n == EDIT_STAR_BLOCK)
        {
            instance_create(_x, _y, o18_BlockStar);
        }
    }
}

scr18_SetDepth(camera_get_view_y(view_get_camera(0)), _yv);
