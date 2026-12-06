if (instance_exists(oGame))
{
    if (oGame.fadeIn || oGame.fadeOut)
        exit;
}

draw_sprite(sprite_index, 24 + (dir * 2) + walkAnimToggle, x, y);

if (yesNoWaiting)
{
    with (o12__Game)
        scr12_DrawTeeth(264);
}
