var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));
var _xGrid = floor((_xv + 96) / 16);
var _yGrid = floor(_yv / 16);
var _img = img;
draw_sprite(s32_SlimePitBig, _img, _xGrid * 16, _yGrid * 16);
_img += 3;

for (var n = 0; n < activeSlimeshadeCount; n++)
{
    with (slimeShade[n])
    {
        for (var i = 0; i < image_xscale; i++)
        {
            var _x = x + (16 * i);
            
            for (var j = 0; j < image_yscale; j++)
            {
                var _y = y + (16 * j);
                scr32_DrawWrapped(s32_SlimePit, _img, _x, _y, 1, 1, _xv, _yv);
            }
        }
    }
}
