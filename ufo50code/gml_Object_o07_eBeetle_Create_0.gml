event_inherited();
depth = 99;
S_GRAVITY = 0.3;
S_RUN_ACCEL = 0.2;
S_RUN_FRIC = 0.5;
S_AIR_ACCEL = 0.4;
S_AIR_FRIC = 0.2;
S_JUMP_SPEED = -6;
S_DJUMP_SPEED = -4;
S_MAX_H = 1;
S_MAX_V = 4;
S_SLOPE_SLOW = 0.7;
hp = 40;
image_speed = 0.2;
state = 0;
moveCount = 30;
faceLeft = image_xscale == -1;

if (instance_exists(o07_Player))
{
    if (o07_Player.x < x)
    {
        faceLeft = true;
        image_xscale = -1;
    }
    else
    {
        faceLeft = false;
        image_xscale = 1;
    }
}

img = 0;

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
