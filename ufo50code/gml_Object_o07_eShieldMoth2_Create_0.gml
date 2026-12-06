event_inherited();
depth = 99;
maxHP = 90;
hp = maxHP;
image_speed = 0;
state = 0;
moveCount = 30;
faceLeft = image_xscale == -1;
crouching = false;
movedirDefault = image_angle;
direction = image_angle + 90;
speed = 2;
turning = 0;
reflectShot = true;
animLoopCount = 0;

with (instance_create(x, y, o07_EnemyRespawner))
{
    respawnType = other.object_index;
    respawnCountMax = 2;
    respawnCount = respawnCountMax;
    owner = other.id;
    faceLeft = other.faceLeft;
    xscale = other.image_xscale;
    yscale = other.image_yscale;
    angle = other.image_angle;
}
