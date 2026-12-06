if (destroyed)
    exit;

for (var i = 0; i < 3; i++)
{
    var xx = x + 8 + scrIRandomRange(-8, 8);
    var yy = y + 8 + scrIRandomRange(-8, 8);
    var fx = instance_create(xx, yy, o32_FxLeaf);
    fx.sprite_index = leaf[num];
}

x = -99;
destroyed = true;
