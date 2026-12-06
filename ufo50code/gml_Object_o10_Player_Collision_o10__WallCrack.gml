if (dashing && o10_Game.drillSys)
{
    instance_create(other.x, other.y, oFX_CloudPuff);
    instance_destroy(other.id);
}
