if (alarm[0] < 20)
    instance_create(x + randSpace(24), y + randSpace(24), oFX_ExplosionSmall);
else
    instance_create(x + randSpace(16), y + randSpace(16), oFX_ExplosionBig);

alarm[0] = 5;
