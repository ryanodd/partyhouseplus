event_inherited();
activeState = STATE_ACTIVE;
deathType = 3;
face = -1;
xsp = -1.5;
yGround = y;
image_speed = 1/3;
mask_index = s24_eLordSpawn;

if (scrIRandomRange(0, 2) == 0)
{
    ysp = -2;
    sprite_index = s24_eLordSpawnJump;
    image_index = 0;
    image_speed = 0;
    state = 1;
}
