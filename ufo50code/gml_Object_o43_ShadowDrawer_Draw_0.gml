with (o43__CourtObject)
{
    if (visible && drawShadow)
    {
        gpu_set_fog(true, c_black, 0, 0);
        draw_sprite_ext(sprite_index, image_index, x, y + 2, 1, 1, imageAngle, c_white, 1);
        gpu_set_fog(false, c_black, 0, 0);
    }
}

with (o43_Athlete)
{
    if (jumpDelta > 0)
    {
        if (team == 1)
        {
            if (knockDownTimer)
                draw_sprite(s43_Shadow, 1, x, y);
            else
                draw_sprite(s43_Shadow, 0, x, y);
        }
        
        if (team == 2)
        {
            if (knockDownTimer)
                draw_sprite(s43_Shadow, 1, x - 2, y);
            else
                draw_sprite(s43_Shadow, 0, x - 1, y);
        }
    }
    
    if (controller)
    {
        var img = controller - 1;
        
        if (switchTimer < 30 && (round(switchTimer / 4) % 2) == 0)
            img += 2;
        else if (pickupAvail)
            img += 4;
        
        var xOff = 0;
        
        if (team == 2)
            xOff = -1;
        
        draw_sprite(s43_PlayerControl, img, x + xOff, y + 14);
    }
}
