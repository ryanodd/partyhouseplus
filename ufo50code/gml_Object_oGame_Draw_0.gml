global.newInputFrame = true;

if (fadeOut && sprite_index != sFadeOutDiamond && sprite_index != sFadeOutDither)
{
    if (fadeStyle == 1)
        sprite_index = sFadeOutDither;
    else
        sprite_index = sFadeOutDiamond;
    
    image_index = 0;
    image_speed = 0.2;
    fadeIn = false;
}
else if (fadeIn && sprite_index != sFadeInDiamond && sprite_index != sFadeInDither)
{
    if (fadeStyle == 1)
        sprite_index = sFadeInDither;
    else
        sprite_index = sFadeInDiamond;
    
    image_index = 0;
    image_speed = 0.2;
}

if (fadeOut)
{
    var _xv = camera_get_view_x(view_get_camera(0));
    var _yv = camera_get_view_y(view_get_camera(0));
    
    for (var j = 0; j < 7; j++)
    {
        for (var i = 0; i < 12; i++)
            draw_sprite(sprite_index, image_index, _xv + (i * 32), _yv + (j * 32));
    }
}
else if (fadeIn)
{
    var _xv = camera_get_view_x(view_get_camera(0));
    var _yv = camera_get_view_y(view_get_camera(0));
    
    for (var j = 0; j < 7; j++)
    {
        for (var i = 0; i < 12; i++)
            draw_sprite(sprite_index, image_index, _xv + (i * 32), _yv + (j * 32));
    }
}
else if (sprite_index == sFadeBlack)
{
    var _xv = camera_get_view_x(view_get_camera(0));
    var _yv = camera_get_view_y(view_get_camera(0));
    
    for (var j = 0; j < 7; j++)
    {
        for (var i = 0; i < 12; i++)
            draw_sprite(sprite_index, image_index, _xv + (i * 32), _yv + (j * 32));
    }
}

if (global.attractModeLibrary)
{
    demoTimer++;
    
    if ((floor(demoTimer / 32) % 2) == 1)
    {
        var _preFont = global.currFont;
        scrFontDefault();
        draw_text_ce(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 204, scrStringManual("misc_demo", 0), 4);
        scrSetFont(_preFont);
    }
}
