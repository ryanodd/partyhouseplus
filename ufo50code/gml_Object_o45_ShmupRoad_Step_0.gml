if (state == 1)
{
    direction = 90;
    speed = 16;
    
    if (y == origY)
    {
        with (o45__Game)
            scrSfx(soundHuxleyBigLand, 70);
        
        state = 0;
        speed = 0;
        
        with (o45__pHux)
        {
            zVel = 8;
            var obj = instance_create(x - 16, y - 8, oFX_CloudPuff);
            obj.depth = 101;
            obj = instance_create(x, y - 12, oFX_CloudPuff);
            obj.depth = 101;
            obj = instance_create(x + 16, y - 8, oFX_CloudPuff);
            obj.depth = 101;
            obj = instance_create(x + 32, y, oFX_CloudPuff);
            obj.depth = 101;
            obj = instance_create(x + 16, y + 8, oFX_CloudPuff);
            obj = instance_create(x, y + 12, oFX_CloudPuff);
            obj = instance_create(x - 16, y + 8, oFX_CloudPuff);
            obj = instance_create(x - 32, y, oFX_CloudPuff);
        }
        
        with (o45_ShmupBlack)
            instance_destroy();
    }
}
