event_inherited();
depth = 99;
maxHP = 90;
hp = maxHP;
type = 1;
image_speed = 0.2;
state = 0;
moveCount = 30;
faceLeft = image_xscale == -1;
crouching = false;
hspeed = 2;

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
