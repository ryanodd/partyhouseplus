flip = false;
flipPrev = flip;
flipStart = flip;

with (instance_create(x, y, o07_EnemyRespawner))
{
    respawnType = other.object_index;
    respawnCountMax = 2;
    respawnCount = respawnCountMax;
    owner = other.id;
    xscale = other.image_xscale;
    yscale = other.image_yscale;
}
