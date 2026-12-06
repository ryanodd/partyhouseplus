if (tPhotoDamage > 0)
    tPhotoDamage--;

if (!init)
{
    if (life != 1)
        popcorn = false;
    
    init = true;
}

if (photoed)
{
    global.g46_photoSprite[photoID] = sprite_index;
    global.g46_photoImage[photoID] = image_index;
    
    if (photoType == 1)
    {
        if (speed != 0)
        {
            x -= lengthdir_x(speed, direction);
            y -= lengthdir_y(speed, direction);
        }
        
        if (tPhoto < 120)
        {
            tPhoto++;
        }
        else
        {
            if (image_speed_photo != 99)
            {
                image_speed = image_speed_photo;
                image_speed_photo = 99;
            }
            
            tPhoto = 0;
            photoed = false;
        }
    }
    else if (photoType == 3)
    {
        ysp += 0.05;
        var enemy = instance_place(x, y + ysp, oEnemy);
        var ground = instance_place(x, y + ysp, oBlockPar);
        
        if (verify(enemy))
        {
            if (!(enemy.photoType == 3 && enemy.photoed))
            {
                with (enemy)
                    scr46_eDamage(3, other.photoBy);
                
                scr46_eDamage(9, photoBy);
            }
        }
        else if (!ground)
        {
            y += ysp;
        }
        else
        {
            y = ground.y - 8;
            var cchain = instance_create(x - 16, y, o46_CollisionChain);
            cchain.num = photoBy;
            cchain = instance_create(x + 16, y, o46_CollisionChain);
            cchain.num = photoBy;
            scr46_eDamage(9, photoBy);
        }
    }
    else if (photoType == 5)
    {
        if (tPhoto == 0)
        {
            image_index = photoImg;
            tShot = 0;
        }
        
        if (tPhoto < 120)
        {
            tPhoto++;
        }
        else
        {
            image_index = 0;
            tPhoto = 0;
            photoed = false;
        }
    }
}
