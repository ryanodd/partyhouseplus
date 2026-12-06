if (scrOnScreenEx(0))
    scrFX(s15_Boom, 0.5, x, y);

obj = instance_create(x, y + 8, o15_JellySmall);
obj.direction = 190;
instance_create(x, y + 8, o15_JellySmall);
