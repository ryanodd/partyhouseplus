if (!stun)
{
    with (other.id)
    {
        instance_create(x, y, o45_WallTopBroke);
        broken = true;
        instance_deactivate_object(id);
    }
}
