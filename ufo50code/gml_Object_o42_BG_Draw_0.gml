draw_clear_alpha(c_black, 1);

for (var j = 0; j < 7; j++)
{
    for (var i = 0; i < 10; i++)
    {
        if (((i * j) % 6) == bgAltNum)
            draw_sprite(s42_BGalt, bgStyle, 32 + (i * 32), j * 32);
        else
            draw_sprite(s42_BG, bgStyle, 32 + (i * 32), j * 32);
    }
}

if (bgMod == 1)
{
    for (var i = 0; i < 10; i++)
        draw_sprite(s42_BG, 0, 32 + (i * 32), camera_get_view_y(view_get_camera(0)));
    
    if (bgModStyle == 1)
    {
        draw_sprite(s42_BGmod, 1 + bgModToggle, 32, 16);
        draw_sprite(s42_BGmod, 1 + bgModToggle, 96, 16);
        draw_sprite(s42_BGmod, 0, 160, 16);
        draw_sprite(s42_BGmod, 3 + bgModToggle, 224, 16);
        draw_sprite(s42_BGmod, 3 + bgModToggle, 288, 16);
    }
    else if (bgModStyle == 2)
    {
        draw_sprite(s42_BGmod, 5, 32, 16);
        draw_sprite(s42_BGmod, 6 + bgModToggle, 96, 16);
        draw_sprite(s42_BGmod, 6 + bgModToggle, 160, 16);
        draw_sprite(s42_BGmod, 8 + bgModToggle, 224, 16);
        draw_sprite(s42_BGmod, 10, 288, 16);
    }
    else if (bgModStyle == 3)
    {
        draw_sprite(s42_BGmod, 11 + (bgModToggle * 2), 32, 16);
        draw_sprite(s42_BGmod, 11 + bgModToggle, 96, 16);
        draw_sprite(s42_BGmod, 14, 160, 16);
        draw_sprite(s42_BGmod, 11 + (bgModToggle * 2), 224, 16);
        draw_sprite(s42_BGmod, 11 + bgModToggle, 288, 16);
    }
    
    with (o42_BGShadowCorner)
        visible = false;
    
    with (o42_BGShadowSide)
    {
        if (y < 108)
            visible = false;
    }
}
else if (bgMod == 2)
{
    if (bgModStyle == 1)
    {
        draw_sprite(s42_BGmod, 1 + bgModToggle, 32, 96);
        draw_sprite(s42_BGmod, 1 + bgModToggle, 96, 96);
        draw_sprite(s42_BGmod, 0, 160, 96);
        draw_sprite(s42_BGmod, 3 + bgModToggle, 224, 96);
        draw_sprite(s42_BGmod, 3 + bgModToggle, 288, 96);
    }
    else if (bgModStyle == 2)
    {
        draw_sprite(s42_BGmod, 5, 32, 96);
        draw_sprite(s42_BGmod, 6 + bgModToggle, 96, 96);
        draw_sprite(s42_BGmod, 6 + bgModToggle, 160, 96);
        draw_sprite(s42_BGmod, 8 + bgModToggle, 224, 96);
        draw_sprite(s42_BGmod, 10, 288, 96);
    }
    else if (bgModStyle == 3)
    {
        draw_sprite(s42_BGmod, 11 + (bgModToggle * 2), 32, 96);
        draw_sprite(s42_BGmod, 11 + bgModToggle, 96, 96);
        draw_sprite(s42_BGmod, 14, 160, 96);
        draw_sprite(s42_BGmod, 11 + (bgModToggle * 2), 224, 96);
        draw_sprite(s42_BGmod, 11 + bgModToggle, 288, 96);
    }
    
    with (o42_BGShadowCorner)
        visible = true;
    
    with (o42_BGShadowSide)
    {
        if (y >= 96)
            visible = false;
    }
}

draw_set_color(c_black);
draw_rectangle(0, 192, 384, 216, 0);
