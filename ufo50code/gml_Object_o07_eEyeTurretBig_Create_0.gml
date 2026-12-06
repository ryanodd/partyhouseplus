event_inherited();
depth = 99;
maxHP = 120;
hp = maxHP;
turnCount = 0;
moveCount = 50;
shotCount = 10;
lookDir = 0;
reflectShot = true;
image_index = 4;
image_speed = 0;

with (instance_create(x, y, o07_EnemyRespawner))
{
    respawnType = other.object_index;
    respawnCountMax = 6;
    respawnCount = respawnCountMax;
    owner = other.id;
}
