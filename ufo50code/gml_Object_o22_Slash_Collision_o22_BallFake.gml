if (other.aliveTime > 20)
{
    with (other.id)
    {
        instance_destroy();
        instance_create(x - 16, y - 16, oFX_CloudPuff);
        instance_create(x + 16, y - 16, oFX_CloudPuff);
        instance_create(x - 16, y + 16, oFX_CloudPuff);
        instance_create(x + 16, y + 16, oFX_CloudPuff);
        scr22_AIReact();
    }
}
