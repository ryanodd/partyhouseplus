if (flying)
    draw_sprite_ext(sprite_index, 4, x, y, faceDirection, 1, 0, c_white, 1);

if (hurtTimer)
{
    scrFlicker(id, 16777215, 8, 8, x, y + flightY, faceDirection, 1, 0);
    
    if (armor > 0 && !attackTimer)
        draw_sprite_ext(sprite_index, 3, x, y + flightY, faceDirection, 1, 0, c_white, 1);
}
else if (hurtArmorTimer)
{
    draw_sprite_ext(sprite_index, image_index, x, y + flightY, faceDirection, 1, 0, c_white, 1);
    
    if (armor > 0 && !attackTimer)
    {
        var oldImage = image_index;
        image_index = 3;
        scrFlicker(id, 16777215, 8, 8, x, y + flightY, faceDirection, 1, 0);
        image_index = oldImage;
    }
}
else
{
    draw_sprite_ext(sprite_index, image_index, x, y + flightY, faceDirection, 1, 0, c_white, 1);
    
    if (armor > 0 && !attackTimer)
        draw_sprite_ext(sprite_index, 3, x, y + flightY, faceDirection, 1, 0, c_white, 1);
}
