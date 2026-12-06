function scr31_mgDraw(arg0, arg1, arg2, arg3)
{
    if (!instance_exists(o31_mgMas))
        exit;
    
    var xGrid = x / 16;
    var yGrid = y / 16;
    var xDraw = round((224 + (xGrid * 16)) - (yGrid * 16));
    var yDraw = round(48 + (xGrid * 8) + (yGrid * 8));
    
    if (arg3 == 0)
        draw_sprite_ext(sprite_index, image_index, xDraw + arg1, yDraw + arg2 + arg0, xface, 1, 0, c_white, 1);
    else if (arg3 == 1)
        draw_sprite(s31_mgShadow, 0, xDraw + 8, yDraw);
    else if (arg3 == 2)
        draw_sprite(s31_mgFloorHelp, 0, round(xDraw / 16) * 16, round(yDraw / 8) * 8);
}
