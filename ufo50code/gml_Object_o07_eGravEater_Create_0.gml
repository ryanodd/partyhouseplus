event_inherited();
depth = 200;
image_index = 6;
image_speed = 0;
maxHP = 40;
hp = maxHP;
damage = 10;
state = 0;
moveCountMax = 40;
moveCount = moveCountMax;
reflectShot = true;

with (instance_create(x, y, o07_EnemyRespawner))
{
    respawnType = other.object_index;
    respawnCountMax = 2;
    respawnCount = respawnCountMax;
    owner = other.id;
    xscale = other.image_xscale;
    yscale = other.image_yscale;
}
