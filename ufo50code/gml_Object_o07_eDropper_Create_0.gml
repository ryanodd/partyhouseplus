event_inherited();
depth = 99;
enemyDrop = o07_eBeetle;
myType = 0;
dropForce = 2;
maxHP = 100;
hp = maxHP;
turnCount = 0;
moveCount = 50;
moveCountMax = 200;

with (instance_create(x, y, o07_EnemyRespawner))
{
    respawnType = other.object_index;
    respawnCountMax = 5;
    respawnCount = respawnCountMax;
    owner = other.id;
    xscale = other.image_xscale;
    yscale = other.image_yscale;
    myType = 0;
}

spawnList = ds_list_create();
spawnMaxDrop = 4;
spawnMaxTotal = 8;
alarm[0] = 1;
