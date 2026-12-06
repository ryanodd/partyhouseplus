if (o27_Player.multiplier > 1)
{
    draw_sprite(s27_bgCatYawn, 0, x, y);
    draw_sprite(s27_bgCatBubble, 0, x, y);
    scrSetFont(global.fontNoShadow);
    draw_set_colour(c_black);
    scrDrawTextCenteredPoint(string(o27_Player.multiplier) + "X", x + 16, y + 4, 8);
    draw_set_colour(c_white);
    scrSetFont(global.fontDefault);
}
else if (collectTimer > 0)
{
    draw_sprite(s27_bgCatYawn, 0, x, y);
    
    if (!blinkToggle)
        draw_sprite(s27_bgCatBubble, 6 + potionType, x, y);
}
else if (o27_Player.collected > 0)
{
    draw_self();
    
    if (o27_Player.collected < 10)
        draw_sprite(s27_bgCatBubble, o27_Player.collected, x, y);
}
else
{
    draw_self();
}
