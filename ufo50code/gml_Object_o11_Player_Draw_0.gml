if (state == 60)
{
    if (drawDly > 0)
    {
        drawDly--;
        exit;
    }
    
    draw_sprite(sprite_index, image_index, x + xEntry, y);
    exit;
}

if (state == 70)
{
    if (tBeam > -144)
    {
        var cc = global.palette[4];
        
        if ((abs(tBeam) % 24) < 12)
            draw_rectangle_color(x - 16, 0, x + 15, y + 7, cc, cc, cc, cc, 0);
        
        draw_sprite_ext(sJump[skin], 0, x, y + tBeam, face, 1, 0, c_white, 1);
    }
    
    exit;
}

if (state == 3)
{
    draw_sprite(s11_Mark, skin, x, y - 14);
}
else if (state == 4)
{
    if (global.halfTime)
        draw_sprite_ext(sprite_index, image_index, x, y - stompTrail, face, yface, 0, c_white, 1);
}

if (state == 9)
    draw_sprite_ext(sJump[skin], 0, x, y, face, 1, rot, c_white, 1);
else if (state != 10)
    draw_sprite_ext(sprite_index, image_index, x, y, face, yface, rot, c_white, 1);
