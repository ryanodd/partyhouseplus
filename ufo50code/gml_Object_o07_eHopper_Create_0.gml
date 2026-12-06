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
maxHP = 50;
hp = maxHP;

with (instance_create(x, y, o07_EnemyRespawner))
{
    respawnType = other.object_index;
    respawnCountMax = 2;
    respawnCount = respawnCountMax;
    owner = other.id;
    xscale = other.image_xscale;
    yscale = other.image_yscale;
}

image_speed = 0.2;
state = 0;
moveCount = 30;
faceLeft = false;
img = 0;
