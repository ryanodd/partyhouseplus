var _preFont = global.currFont;

if (state == STATE_APPEAR)
{
    var notifX = camera_get_view_x(view_get_camera(0)) + xPos;
    var notifY = camera_get_view_y(view_get_camera(0)) + 8;
    draw_sprite(sAchNotif, 0, camera_get_view_x(view_get_camera(0)) + xPos, camera_get_view_y(view_get_camera(0)) + 8);
    var _achIconsStartFrame = 35;
    draw_sprite(sAchIcons, _achIconsStartFrame + achCurr, notifX + 2, notifY - 1);
    scrSetFont(global.fontThinOutline);
    draw_set_color(global.palette[16]);
    draw_text(notifX + 40, notifY + 9, scrStringManual("ach_attained", 0));
    var navColor = global.palette[global.BG_MAIN_COLOR[global.libraryBG]];
    draw_set_color(navColor);
    scrSetFont(global.fontTall);
    draw_text(notifX + 40, notifY + 9 + 8, global.achName[achCurr]);
    scrSetFont(global.fontThinOutline);
    draw_set_color(global.palette[0]);
    draw_text_ext(notifX + 40, notifY + 9 + 24, global.achDesc[achCurr], 8, 176);
}

scrSetFont(_preFont);
