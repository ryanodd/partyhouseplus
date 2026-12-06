if (!disableAll)
{
    timer++;
    
    if ((timer % 24) == 0)
        animToggle = !animToggle;
}

if (!verify(o42_BG))
    exit;

draw_sprite(sprite_index, ((o42_BG.wallStyle * 2) - 1) + animToggle, x, y);
