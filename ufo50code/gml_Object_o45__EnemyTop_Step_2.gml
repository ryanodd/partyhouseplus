event_inherited();

if (hp < 1)
{
    instance_create(x, y, oFX_CloudPuff);
    instance_destroy();
}
