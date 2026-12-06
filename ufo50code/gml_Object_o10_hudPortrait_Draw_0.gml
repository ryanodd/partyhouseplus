if (global.textboxExists)
{
    textbox = oTextBox;
    
    if (textbox.currStr > 3)
        draw_sprite(sprite_index, 0, x, y);
    else
        draw_self();
}
else
{
    draw_sprite(sprite_index, 0, x, y);
}
