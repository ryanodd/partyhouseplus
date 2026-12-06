if (type != other.type)
{
    with (other)
    {
        hp -= 1;
        blink = 20;
        alarm[11] = 1;
    }
    
    instance_create(x, y, o25_fxAcid);
    instance_destroy();
}
