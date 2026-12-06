if (state == 0)
{
    if (ySpeed < 3)
        ySpeed += 0.1;
    else
        ySpeed = 3;
    
    ground = instance_place(x, y + ySpeed, oCliff);
    
    if (!ground)
    {
        y += ySpeed;
    }
    else if (ySpeed > 1)
    {
        ySpeed = -(ySpeed * 0.5);
    }
    else
    {
        ySpeed = 0;
        y = ground.y - 5;
        image_index++;
        image_speed = 0.25;
        state++;
    }
}
else if (state == 1)
{
    if (t++ >= 30)
    {
        scrSfx(sfx_explosion00, 50);
        
        for (var i = 0; i < 8; i++)
        {
            var bullet = instance_create(x, y, o34_eBullet3);
            bullet.direction = i * 45;
            bullet.speed = 3;
            bullet.timer = 30;
        }
        
        instance_destroy();
    }
}
