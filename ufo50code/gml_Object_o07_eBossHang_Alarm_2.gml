var tx = randSpace(48);
var ty = randSpace(32);
instance_create(x + tx, y + ty, oFX_ExplosionBig);
instance_create(x + tx, y + ty, o07_ExplosionGen);
alarm[2] = 20;
