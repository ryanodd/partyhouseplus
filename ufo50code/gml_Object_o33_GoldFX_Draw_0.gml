if (goldTimer)
{
    goldTimer -= 0.5;
    scrSetFont(global.fontDefault);
    draw_set_color(global.palette[3]);
    draw_text(x + 16, ((y + 16) - (30 - round(goldTimer))) + 1, string(value));
    draw_sprite(s33_Gold, 1, x + 8, (y + 16) - (30 - round(goldTimer)));
}
else
{
    instance_destroy();
}
