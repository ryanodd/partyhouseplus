var _x = (camera_get_view_x(view_get_camera(0)) div 16) - 1;
var _y = (camera_get_view_y(view_get_camera(0)) div 16) - 1;
var _width = 26;
var _height = 15;

if (tileFlicker > 0)
{
    tile_layer_hide(200000);
    tile_layer_hide(200001);
    tile_layer_hide(200002);
    tile_layer_hide(200003);
    tile_layer_hide(100000);
    tile_layer_hide(10000);
    
    if (layer_exists("TileCorrections"))
        layer_set_visible("TileCorrections", false);
}
