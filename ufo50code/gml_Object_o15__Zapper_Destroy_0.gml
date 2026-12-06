instance_create(x + 8, y + 8, oFX_ExplosionSmall);

for (i = 0; i < 4; i++)
{
    with (zap[i])
        instance_destroy();
}
