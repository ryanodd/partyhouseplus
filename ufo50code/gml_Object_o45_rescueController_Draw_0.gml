var _mox = camera_get_view_x(view_get_camera(0)) + (TILE_XOFFSET * TILE_SIZE);
var _moy = camera_get_view_y(view_get_camera(0)) + (TILE_YOFFSET * TILE_SIZE);

for (var _xx = 0; _xx < MAP_WIDTH; _xx++)
{
    for (var _yy = 0; _yy < MAP_HEIGHT; _yy++)
    {
        var _m = ds_grid_get(MAP, _xx, _yy);
        
        switch (_m)
        {
            case -1:
                if (_yy < (MAP_HEIGHT - 1))
                    draw_sprite_ext(s45_rescueTile, lerp(lerp(3, 2, (_xx + _yy) % 2), 1, ds_grid_get(MAP, _xx, _yy + 1) > -1), _mox + (_xx * TILE_SIZE), _moy + (_yy * TILE_SIZE), TILE_SIZE / 16, TILE_SIZE / 16, 0, c_white, 1);
                else
                    draw_sprite_ext(s45_rescueTile, lerp(3, 2, _xx % 2), _mox + (_xx * TILE_SIZE), _moy + (_yy * TILE_SIZE), TILE_SIZE / 16, TILE_SIZE / 16, 0, c_white, 1);
                
                break;
            
            case 0.5:
                draw_sprite_ext(s45_rescueTile, 5, _mox + (_xx * TILE_SIZE), _moy + (_yy * TILE_SIZE), TILE_SIZE / 16, TILE_SIZE / 16, 0, c_white, 1);
                break;
            
            case -2:
                break;
            
            case -3:
                draw_sprite_ext(s45_rescueTile, 6, _mox + (_xx * TILE_SIZE), _moy + (_yy * TILE_SIZE), TILE_SIZE / 16, TILE_SIZE / 16, 0, c_white, 1);
                break;
            
            case -5:
                draw_sprite_ext(s45_rescueTile, 0, _mox + (_xx * TILE_SIZE), _moy + (_yy * TILE_SIZE), TILE_SIZE / 16, TILE_SIZE / 16, 0, c_red, 1);
                break;
            
            case -6:
                draw_sprite_ext(s45_rescueTile, 0, _mox + (_xx * TILE_SIZE), _moy + (_yy * TILE_SIZE), TILE_SIZE / 16, TILE_SIZE / 16, 0, c_lime, 1);
                break;
            
            default:
                draw_sprite_ext(s45_rescueTile, lerp(0, 4, _m % 2), _mox + (_xx * TILE_SIZE), _moy + (_yy * TILE_SIZE), TILE_SIZE / 16, TILE_SIZE / 16, 0, c_white, 1);
                break;
        }
    }
}
