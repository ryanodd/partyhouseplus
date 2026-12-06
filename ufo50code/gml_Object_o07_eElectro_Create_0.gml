event_inherited();
depth = 99;
maxHP = 100;
hp = maxHP;
image_speed = 0.1;
state = 0;
moveCountMax = 301;
moveCount = moveCountMax;
faceLeft = false;
crouching = false;
maxSpeed = 0.5;
hspeed = maxSpeed;

with (instance_create(x, y, o07_EnemyRespawner))
{
    respawnType = other.object_index;
    respawnCountMax = 3;
    respawnCount = respawnCountMax;
    owner = other.id;
    xscale = other.image_xscale;
    yscale = other.image_yscale;
}
