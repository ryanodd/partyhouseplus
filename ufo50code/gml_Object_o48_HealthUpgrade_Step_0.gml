var explosion = instance_place(x, y, o48_Explosion);

if (verify(explosion))
{
    with (explosion)
        instance_destroy();
    
    scrFFrame(10);
    
    for (var i = 0; i < 7; i++)
    {
        for (var j = 0; j < 7; j++)
            instance_create((x - 40) + (16 * i), (y - 24) + (16 * j), o48_Explosion);
    }
    
    instance_destroy();
}
