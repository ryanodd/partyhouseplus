draw_sprite(s27_pShadow, 0, x, y);

if (dropOffAnim)
    draw_self();
else
    draw_sprite(sprite_index, (dir * 2) + walkAnimToggle, x, y - z);

if (o27__Game.state == -1 && walkAnimToggle)
    draw_sprite(s27_pArrows, 0, x, y);

if (o27__Game.debugOn)
{
    if (debugBackedUp)
        draw_text(x, y, "BACKED UP!!!");
    else
        draw_text(x, y, string(walkSpeed) + ":" + string(chargeCount));
    
    draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 32, string(segLast) + ":");
    
    for (i = 0; i < 10; i++)
        draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 40 + (8 * i), string(segs[i]));
}
