if (instance_place(x, y - 8, o07_pMeteorSlam) || instance_place(x, y + 40, o07_pMeteorSlam))
{
    instance_create(x + 4, y + 4, oFX_CloudPuff);
    instance_create(x + 28, y + 4, oFX_CloudPuff);
    instance_create(x + 4, y + 28, oFX_CloudPuff);
    instance_create(x + 28, y + 28, oFX_CloudPuff);
    
    with (o07_Player)
    {
        x = other.x + 16;
        flipped = true;
        
        if (flip)
            vspd = -12;
        else
            vspd = 12;
    }
    
    instance_destroy();
}
