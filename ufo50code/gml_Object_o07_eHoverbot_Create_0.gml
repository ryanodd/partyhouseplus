event_inherited();
depth = 200;
image_speed = 0.25;
maxHP = 120;
hp = maxHP;
damage = 20;
state = 0;
moveCountMax = 40;
moveCount = moveCountMax;
hshake = 0;
vshake = 0;

with (instance_create(x, y, o07_EnemyRespawner))
{
    respawnType = o07_eHoverbot;
    respawnCount = 5;
    owner = other.id;
}
