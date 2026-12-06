if (alarm[0] > 30 || (alarm[0] % 2) == 1)
{
    draw_set_halign(fa_center);
    scrSetFont(global.fontDefault);
    draw_text(x, y, str);
    draw_set_halign(fa_left);
    y -= 0.5;
}
