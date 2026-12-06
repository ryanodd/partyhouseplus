if (!init)
    exit;

if (!drawBackground)
    exit;

if (!instance_exists(o38_Mas))
    exit;

if (o38_Mas.state != 0)
    exit;

var _gameMode = o38_Mas.gameMode;

if (_gameMode == MODE_OVERWORLD)
{
    for (var i = 0; i < siz; i += 256)
    {
        for (var j = 0; j < siz; j += 256)
            draw_sprite_part(bg38_UFO_II_bg, 0, xm[lv], ym[lv], 256, 256, i, j);
    }
    
    draw_sprite(bg38_UFO_II_void, 0, vx[0], vy[0]);
    draw_sprite(bg38_UFO_II_void, 0, vx[1], vy[1]);
    draw_sprite(bg38_UFO_II_void, 0, vx[2], vy[2]);
}
