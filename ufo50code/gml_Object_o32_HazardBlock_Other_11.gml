if (destroyed)
    exit;

var fx = scrFX(sFX_ExplosionSmall, 1/3, x + 8, y + 8);
fx.depth = -10;
var hole = instance_create(x, y, o32_FxPothole);
hole.sprite_index = s32_FxPotholeB;
hole.visible = true;
x = -99;
destroyed = true;
