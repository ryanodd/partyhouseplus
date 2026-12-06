if (num == 0)
    exit;

var _sprite = s[num];

if (_sprite != -1)
    draw_sprite(_sprite, image_index, x, y);

if (state == 1)
{
    var xBar = camera_get_view_x(view_get_camera(0));
    var yBar = camera_get_view_y(view_get_camera(0)) + 176;
    draw_rectangle_color(xBar, yBar, xBar + 384, yBar + 40, c_black, c_black, c_black, c_black, 0);
    
    for (var i = 0; i < (line + 1); i++)
        draw_text(xBar + 64, yBar + 8 + (i * 8), textPart[i]);
}
