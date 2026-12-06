if (disableMovement)
    exit;

dripTimer++;

if (dripTimer >= 75)
{
    dripTimer = 0;
    image_index = 0;
    var block = instance_create(x, y, o41_DirtClod);
    
    with (block)
    {
        var fallingBlock = scr41_ObjectThrow(block, x, y, 0, 0, 1);
        
        with (fallingBlock)
        {
            throwDamage = 20;
            fragile = true;
        }
        
        instance_destroy();
    }
}
