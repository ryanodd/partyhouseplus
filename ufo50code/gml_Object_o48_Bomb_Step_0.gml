if (disabled)
    exit;

event_inherited();
timer++;

if (timer >= 150)
{
    with (o48_Game)
        scrSfx(soundExplode, 70);
    
    instance_create(x, y, o48_Explosion);
    instance_create(x - 16, y, o48_Explosion);
    instance_create(x - 16, y - 16, o48_Explosion);
    instance_create(x, y - 16, o48_Explosion);
    instance_create(x + 16, y - 16, o48_Explosion);
    instance_create(x + 16, y, o48_Explosion);
    instance_create(x + 16, y + 16, o48_Explosion);
    instance_create(x, y + 16, o48_Explosion);
    instance_create(x - 16, y + 16, o48_Explosion);
    instance_destroy();
}
