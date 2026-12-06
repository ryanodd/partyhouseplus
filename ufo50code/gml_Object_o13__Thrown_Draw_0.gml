if (objArmed)
{
    var flickerColor;
    
    if (objTeam == 0)
        flickerColor = 16777215;
    
    if (objTeam == 1)
        flickerColor = global.palette[9];
    
    if (objTeam == 2)
        flickerColor = global.palette[12];
    
    if (objFaceDirection == RIGHT || !objBiDirectional)
        scrFlicker(id, flickerColor, 24, 6, x, y, 1, 1, 0);
    else
        scrFlicker(id, flickerColor, 24, 6, x + 16, y, -1, 1, 0);
}
else if (objFaceDirection == RIGHT || !objBiDirectional)
{
    draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, 0, c_white, 1);
}
else
{
    draw_sprite_ext(sprite_index, image_index, x + 16, y, -1, 1, 0, c_white, 1);
}
