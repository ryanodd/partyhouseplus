event_inherited();
depth = 200;
image_speed = 0.25;
maxHP = 10;
hp = maxHP;
damage = 20;
state = 0;
moveCountMax = 40;
moveCount = moveCountMax;

with (instance_create(x, y, o07_EnemyRespawner))
{
    respawnType = other.object_index;
    respawnCountMax = 2;
    respawnCount = respawnCountMax;
    owner = other.id;
    xscale = other.image_xscale;
    yscale = other.image_yscale;
}

deathStyle = 1;
