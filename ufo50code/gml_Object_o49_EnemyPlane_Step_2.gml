event_inherited();
image_speed *= 2;
flashTimer++;
sprite_index = s49_EnemyPlane;

if (rageCounter >= RAGE_WARNING && rageCounter < RAGE_EXPIRE)
{
    if ((floor(flashTimer / 5) % 2) == 0)
        sprite_index = s49_EnemyPlaneFlash;
}
