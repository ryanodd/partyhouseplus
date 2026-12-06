function scr12_DrawTeeth(arg0)
{
    scrDrawMenuBorder(viewx + arg0, viewy + 184, 112, 32);
    draw_set_halign(fa_right);
    draw_text(viewx + arg0 + 96, viewy + 196, string(teeth) + " " + o12__Game.MONEY_SYMBOL);
    draw_set_halign(fa_left);
}
