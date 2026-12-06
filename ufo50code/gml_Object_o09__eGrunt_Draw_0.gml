if (!instance_exists(o09__Game))
    exit;

if (sprite_index == -1)
{
    if (o09__Game.debugSprite == -1)
        o09__Game.debugSprite = id;
    
    if (id == o09__Game.debugSprite)
        draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), string(x) + "," + string(y));
    
    exit;
}

var _face = 1;

if (faceLeft || !flipSprite)
    _face = -1;

var img = animStart + animFrame;
var yscaleFlip = 0;

if (image_yscale == -1)
    yscaleFlip = 48;

var _y = y - yscaleFlip - z;

if (yLandOffset > 0)
    _y += 1;

if (state == -3)
{
    draw_self();
}
else if (state == 1000)
{
    if (shadowBig)
        draw_sprite(s09_ShadowBig, 0, x, 284);
    else
        draw_sprite(s09_Shadow, 0, x, 284);
    
    draw_sprite_ext(sprite_index, img, x, _y, image_xscale, image_yscale, image_angle, c_white, 1);
}
else if (chargeBlink)
{
    scrSpriteColored(sprite_index, img, x, _y, _face, image_yscale, 16777215);
}
else if (!blinkToggle)
{
    draw_sprite_ext(sprite_index, img, x, _y, _face, image_yscale, image_angle, c_white, 1);
}
else if (type == ENEMY_BOMBER || type == ENEMY_UFO)
{
    if (type == ENEMY_BOMBER)
        img = 25;
    else if (type == ENEMY_UFO)
        img = 22;
    
    draw_sprite_ext(sprite_index, img, x, _y, _face, image_yscale, 0, c_white, 1);
}

if (o09__Game.debugOn)
{
    draw_set_colour(#E03C32);
    draw_text(x - 16, y - 8, string(state));
    draw_set_colour(c_white);
    draw_text(x, y - 8, " HP:" + string(hp));
    draw_text(x, (y - 8) + 8, " A:" + string(animState));
    draw_text(x, (y - 8) + 16, " BC:" + string(blockCount));
}
