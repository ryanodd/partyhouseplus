if (trigger == 1)
{
    for (var i = 0; i < 2; i++)
        instance_create(x + scrIRandomRange(4, 12), y + scrIRandomRange(0, 16), o11_bgStone);
    
    instance_destroy();
}
