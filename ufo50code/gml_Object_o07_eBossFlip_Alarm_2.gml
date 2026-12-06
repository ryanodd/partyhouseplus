var tx = randSpace(16);
var ty = randSpace(24);
instance_create(x + tx, y + ty, oFX_ExplosionBig);
instance_create(x + tx, y + ty, o07_ExplosionGen);
spin = 0;
alarm[2] = 20;
