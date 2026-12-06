if (type != other.type)
{
    instance_create(x, y, o25_fxAcid);
    other.shakeCount = 20;
    other.hp -= 1;
    instance_destroy();
}
