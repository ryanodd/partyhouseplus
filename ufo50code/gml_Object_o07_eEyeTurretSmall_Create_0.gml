event_inherited();
depth = 99;
maxHP = 80;
hp = maxHP;
turnCount = 0;
moveCount = 50;

with (instance_create(x, y, o07_EnemyRespawner))
{
    respawnType = other.object_index;
    respawnCountMax = 2;
    respawnCount = respawnCountMax;
    owner = other.id;
}
