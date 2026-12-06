if (tripCount)
{
    var fallSprite = s14_qFall;
    
    if (body == o14_Game.BODY_BLUE)
        fallSprite = s14_qFallBlueBody;
    
    if (body == o14_Game.BODY_YELLOW)
        fallSprite = s14_qFallYellowBody;
    
    if (body == o14_Game.BODY_WHITE)
        fallSprite = s14_qFallWhiteBody;
    
    if (drugs)
        fallSprite = s14_qFallDrug;
    
    if (z == 0)
    {
        draw_sprite(fallSprite, 1, x, y + z);
        
        if (nose == o14_Game.NOSE_PURPLE)
            draw_sprite(s14_qFallPurpleNose, 1, x, y + z);
        
        if (nose == o14_Game.NOSE_YELLOW)
            draw_sprite(s14_qFallYellowNose, 1, x, y + z);
        
        if (nose == o14_Game.NOSE_BIG)
            draw_sprite(s14_qFallBigNose, 1, x, y + z);
    }
    else
    {
        draw_sprite(fallSprite, 0, x, y + z);
        
        if (nose == o14_Game.NOSE_PURPLE)
            draw_sprite(s14_qFallPurpleNose, 0, x, y + z);
        
        if (nose == o14_Game.NOSE_YELLOW)
            draw_sprite(s14_qFallYellowNose, 0, x, y + z);
        
        if (nose == o14_Game.NOSE_BIG)
            draw_sprite(s14_qFallBigNose, 0, x, y + z);
    }
}
else if (speed == 0)
{
    draw_sprite(sprite_index, 0, x, y);
    
    if (roids)
        draw_sprite(s14_qRunBuffArms, 0, x, y);
    
    if (nose == o14_Game.NOSE_PURPLE)
        draw_sprite(s14_qRunPurpleNose, 0, x, y);
    
    if (nose == o14_Game.NOSE_YELLOW)
        draw_sprite(s14_qRunYellowNose, 0, x, y);
    
    if (nose == o14_Game.NOSE_BIG)
        draw_sprite(s14_qRunBigNose, 0, x, y);
}
else if (speed > 0)
{
    if (cripple && floor(image_index) == 3)
        image_index++;
    
    draw_self();
    
    if (roids)
        draw_sprite(s14_qRunBuffArms, image_index, x, y);
    
    if (nose == o14_Game.NOSE_PURPLE)
        draw_sprite(s14_qRunPurpleNose, image_index, x, y);
    
    if (nose == o14_Game.NOSE_YELLOW)
        draw_sprite(s14_qRunYellowNose, image_index, x, y);
    
    if (nose == o14_Game.NOSE_BIG)
        draw_sprite(s14_qRunBigNose, image_index, x, y);
}

if (stunCount && speed == 0 && state == STATE_RACING)
    draw_sprite(s14_DizzyStars, floor(stunCount / 5) % 3, x - 8, y - 8);

if (o14_Game.debugOn)
{
    draw_text(x, y, string(qSpeed));
    draw_text(x, y + 8, string(clumsy));
    draw_text(x, y + 16, string(alarm[0]));
}
