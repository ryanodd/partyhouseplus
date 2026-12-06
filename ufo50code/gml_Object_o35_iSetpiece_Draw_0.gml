draw_clear(c_black);
draw_sprite(setpieceSprite, setpieceFrame, 72, y);

if (o35_Game.currentFloor == 6 && !instance_exists(o35__Enemy))
{
    if (setpieceState & 1)
        draw_sprite(s35_finalGems, 4, global.g35_tx + 168, 120);
    
    if (setpieceState & 2)
        draw_sprite(s35_finalGems, 5, global.g35_tx + 168, 128);
    
    if (setpieceState & 4)
        draw_sprite(s35_finalGems, 6, global.g35_tx + 168, 136);
}
else if (instance_exists(o35_eAbyssLord))
{
    with (o35_eAbyssLord)
    {
        draw_set_color(c_black);
        draw_set_alpha(min(bgFade, 1));
        draw_rectangle(0, 0, 384, 176, 0);
        draw_set_alpha(min(bgFade - 1, 1));
        draw_rectangle(0, 176, 384, 216, 0);
        draw_set_alpha(1);
        draw_set_color(c_white);
    }
}
