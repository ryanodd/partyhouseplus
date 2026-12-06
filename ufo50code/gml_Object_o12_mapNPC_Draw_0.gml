if (instance_exists(oGame))
{
    if (oGame.fadeIn || oGame.fadeOut)
        exit;
}

draw_sprite(sprite_index, (type * 8) + (dir * 2) + walkAnimToggle, x, y);

if (dispTeeth)
{
    with (o12__Game)
        scr12_DrawTeeth(264);
}
