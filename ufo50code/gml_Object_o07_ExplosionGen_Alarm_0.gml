instance_create(x + randSpace(explosionRadius), y + randSpace(explosionRadius), oFX_WhiteBall);
explosionNum++;

if (explosionNum < explosionMax)
    alarm[0] = 5;
else
    instance_destroy();
