if (o39__Game.currRoom == ROOM_STUDY_COMPUTER && state == 1 && y < (camera_get_view_y(view_get_camera(0)) + 152))
{
    draw_sprite(sprite_index, 6, x, y);
}
else if (o39__Game.state == STATE_TEXT_USE_ITEM_ON)
{
    if (o39__Game.item1 == "THE ARMED CROSSBOW")
        draw_sprite(sprite_index, 5, x, y);
    else
        draw_sprite(sprite_index, 4, x, y);
}
else
{
    draw_sprite(sprite_index, state, x, y);
}

if (o39__Game.debugToggle)
    draw_text(x, y - 16, string(o39__Game.item1));
