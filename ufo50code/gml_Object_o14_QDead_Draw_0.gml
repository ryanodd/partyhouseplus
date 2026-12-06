if (bodyOn)
{
    if (drugs)
        draw_sprite(s14_qFallDrug, 1, x, y);
    else if (body == o14_Game.BODY_BLUE)
        draw_sprite(s14_qFallBlueBody, 1, x, y);
    else if (body == o14_Game.BODY_YELLOW)
        draw_sprite(s14_qFallYellowBody, 1, x, y);
    else if (body == o14_Game.BODY_WHITE)
        draw_sprite(s14_qFallWhiteBody, 1, x, y);
    else
        draw_sprite(s14_qFall, 1, x, y);
    
    if (nose == o14_Game.NOSE_PURPLE)
        draw_sprite(s14_qFallPurpleNose, 1, x, y);
    
    if (nose == o14_Game.NOSE_YELLOW)
        draw_sprite(s14_qFallYellowNose, 1, x, y);
    
    if (nose == o14_Game.NOSE_BIG)
        draw_sprite(s14_qFallBigNose, 1, x, y);
}

if (angelOn)
    draw_sprite(s14_qAngel, image_index, x, angelY);
