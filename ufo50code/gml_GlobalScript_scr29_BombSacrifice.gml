function scr29_BombSacrifice()
{
    x = scrQuantize(x, 8);
    y = scrQuantize(y, 8);
    instance_create(x, y - 48, o29_ExplosionSmall);
    instance_create(x - 32, y - 32, o29_ExplosionSmall);
    instance_create(x - 16, y - 32, o29_ExplosionSmall);
    instance_create(x, y - 32, o29_ExplosionSmall);
    instance_create(x + 16, y - 32, o29_ExplosionSmall);
    instance_create(x + 32, y - 32, o29_ExplosionSmall);
    instance_create(x - 32, y - 16, o29_ExplosionSmall);
    instance_create(x - 16, y - 16, o29_ExplosionSmall);
    instance_create(x, y - 16, o29_ExplosionSmall);
    instance_create(x + 16, y - 16, o29_ExplosionSmall);
    instance_create(x + 32, y - 16, o29_ExplosionSmall);
    instance_create(x - 48, y, o29_ExplosionSmall);
    instance_create(x - 32, y, o29_ExplosionSmall);
    instance_create(x - 16, y, o29_ExplosionSmall);
    instance_create(x, y, o29_ExplosionSmall);
    instance_create(x + 16, y, o29_ExplosionSmall);
    instance_create(x + 32, y, o29_ExplosionSmall);
    instance_create(x + 48, y, o29_ExplosionSmall);
    instance_create(x - 32, y + 16, o29_ExplosionSmall);
    instance_create(x - 16, y + 16, o29_ExplosionSmall);
    instance_create(x, y + 16, o29_ExplosionSmall);
    instance_create(x + 16, y + 16, o29_ExplosionSmall);
    instance_create(x + 32, y + 16, o29_ExplosionSmall);
    instance_create(x - 32, y + 32, o29_ExplosionSmall);
    instance_create(x - 16, y + 32, o29_ExplosionSmall);
    instance_create(x, y + 32, o29_ExplosionSmall);
    instance_create(x + 16, y + 32, o29_ExplosionSmall);
    instance_create(x + 32, y + 32, o29_ExplosionSmall);
    instance_create(x, y + 48, o29_ExplosionSmall);
    return true;
}
