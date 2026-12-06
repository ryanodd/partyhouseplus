if (state == 99)
    exit;

if (state == 50)
{
    if (t <= 20)
        draw_sprite(sprite_index, 0, xx[hole], yy[hole]);
    else
        draw_sprite(sprite_index, 1, xx[hole], yy[hole]);
}
else if (state == 51)
{
    if (t <= 20)
        draw_sprite(sprite_index, 1, xx[hole], yy[hole]);
    else
        draw_sprite(sprite_index, 0, xx[hole], yy[hole]);
}
else
{
    event_inherited();
}

var lbar = ceil(16 * (life / 70));

for (var i = 0; i < lbar; i++)
    draw_sprite(s16_HudBoss, 0, 1704 + (4 * i), 16);

scrSetFont(global.fontTall);
draw_text(1704, 32, ENEMY_NAME);
scrSetFont(global.fontDefault);
