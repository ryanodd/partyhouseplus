if (sprite_index == s27_EnemyLook)
    draw_sprite(sprite_index, dir, x, y);
else
    draw_self();

if (o27__Game.debugOn)
    draw_text(x, y, string(state) + ":" + string(moveCount));
