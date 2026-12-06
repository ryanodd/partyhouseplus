if (trigger == 1)
{
    for (var i = 0; i < 3; i++)
        instance_create(x + scrIRandomRange(-4, 20), y + scrIRandomRange(0, 16), o11_bgLeaf);
    
    instance_destroy();
}
