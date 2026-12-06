event_inherited();
depth = 99;
maxHP = 80;
hp = maxHP;
image_speed = 0.2;
state = 0;
moveCount = 30;
faceLeft = image_xscale == -1;
crouching = false;
hspeed = 1 * image_xscale;

with (instance_create(x, y, o07_EnemyRespawner))
{
    respawnType = other.object_index;
    respawnCountMax = 2;
    respawnCount = respawnCountMax;
    owner = other.id;
    faceLeft = other.faceLeft;
    xscale = other.image_xscale;
    yscale = other.image_yscale;
}

isShooting = false;
