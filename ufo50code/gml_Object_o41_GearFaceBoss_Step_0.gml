if (disableMovement)
    exit;

event_inherited();

if (timer < 100)
{
    timer++;
    headY = -15;
    image_index = 0;
    animTimer++;
    
    if ((animTimer % 16) == 0)
    {
        with (head)
        {
            image_index++;
            
            if (image_index > 3)
                image_index = 0;
            
            harmful = false;
        }
    }
    
    headAttached = true;
}
else if (timer >= 100 && timer < 150)
{
    timer++;
    
    with (o41_Mini)
    {
        if (x < other.x)
            other.faceDirection = LEFT;
        else
            other.faceDirection = RIGHT;
    }
    
    headY = -11;
    image_index = 1;
    
    with (head)
    {
        image_index = 4;
        harmful = false;
    }
    
    headAttached = true;
}
else if (timer == 150)
{
    timer++;
    
    with (o41_Mini)
    {
        if (x < other.x)
            other.faceDirection = LEFT;
        else
            other.faceDirection = RIGHT;
    }
    
    scrJPlat_Accelerate(id, 1.8, -5, faceDirection, false);
}
else if (timer == 151)
{
    if (onGround)
    {
        with (o41_Game)
        {
            scrSfx(soundGearfaceStomp, 80);
            screenShake = 48;
        }
        
        for (var i = 32; i < 632; i += 16)
            scrFX(s41_GroundBlast, 0.1, i + 8, 168);
        
        timer++;
    }
    
    headY = -15;
    image_index = 2;
    
    with (head)
    {
        image_index = 4;
        harmful = false;
    }
    
    headAttached = true;
}
else if (timer > 151 && timer < 200)
{
    if (timer == 160)
    {
        with (o41_Mini)
        {
            if (onGround)
                scr41_DamageMini(other.damage);
        }
    }
    
    timer++;
    headY = -15;
    image_index = 0;
    animTimer++;
    
    if ((animTimer % 16) == 0)
    {
        with (head)
        {
            image_index++;
            
            if (image_index > 3)
                image_index = 0;
            
            harmful = false;
        }
    }
    
    headAttached = true;
}
else if (timer >= 200 && timer < 275)
{
    timer++;
    animTimer++;
    headY = -15;
    image_index = 0;
    
    if ((animTimer % 8) == 0)
    {
        with (head)
        {
            image_index++;
            
            if (image_index > 3)
                image_index = 0;
            
            harmful = false;
        }
    }
    
    headAttached = true;
}
else if (timer == 275)
{
    with (o41_Game)
        scrSfx(soundGearfaceShoot1, 60);
    
    with (head)
        harmful = true;
    
    timer++;
    image_index = 0;
    headAttached = false;
    
    with (o41_Mini)
    {
        if (x < other.x)
            other.faceDirection = LEFT;
        else
            other.faceDirection = RIGHT;
    }
    
    scrJPlat_Accelerate(head, 5, 0, faceDirection, false);
}
else if (timer == 276)
{
    headAttached = false;
    image_index = 0;
    animTimer++;
    
    if ((animTimer % 6) == 0)
    {
        with (head)
        {
            image_index++;
            
            if (image_index > 3)
                image_index = 0;
            
            harmful = true;
        }
    }
    
    with (head)
    {
        deltaX *= 0.97;
        
        if (abs(deltaX) < 0.1)
        {
            deltaX = 0;
            other.timer++;
        }
    }
}
else if (timer >= 277 && timer < 370)
{
    timer++;
    image_index = 0;
    headAttached = false;
    animTimer++;
    
    if ((animTimer % 3) == 0)
    {
        with (head)
        {
            image_index++;
            
            if (image_index > 3)
                image_index = 0;
            
            harmful = true;
        }
    }
}
else if (timer == 370)
{
    headAttached = false;
    image_index = 0;
    animTimer++;
    
    if ((animTimer % 4) == 0)
    {
        with (head)
        {
            if (image_index == 1 || image_index == 2 || image_index == 3)
            {
                image_index++;
                
                if (image_index > 3)
                    image_index = 0;
            }
            else
            {
                with (o41_Game)
                    scrSfx(soundGearfaceShoot2, 60);
                
                other.timer++;
                image_index = 4;
                scr41_FireProjectile(o41_GearSmall, x, y, 3, -3);
                scr41_FireProjectile(o41_GearSmall, x, y, 4.5, 0);
                scr41_FireProjectile(o41_GearSmall, x, y, 3, 3);
                scr41_FireProjectile(o41_GearSmall, x, y, 0, 4.5);
                scr41_FireProjectile(o41_GearSmall, x, y, -3, 3);
                scr41_FireProjectile(o41_GearSmall, x, y, -4.5, 0);
                scr41_FireProjectile(o41_GearSmall, x, y, -3, -3);
                scr41_FireProjectile(o41_GearSmall, x, y, 0, -4.5);
            }
            
            faceDirection = other.faceDirection;
        }
    }
}
else if (timer >= 371 && timer < 405)
{
    headAttached = false;
    image_index = 0;
    
    with (head)
    {
        faceDirection = other.faceDirection;
        image_index = 4;
        harmful = true;
    }
    
    timer++;
}
else if (timer >= 405)
{
    headAttached = false;
    image_index = 0;
    
    with (head)
    {
        if (x > other.x)
            scrJPlat_Accelerate(id, -4, 0, 1, false);
        else
            scrJPlat_Accelerate(id, 4, 0, 1, false);
        
        image_index = 0;
        faceDirection = other.faceDirection;
        
        if (abs((x - other.x) + other.headX) < 4)
        {
            other.headAttached = true;
            deltaX = 0;
            other.timer = 0;
        }
        
        harmful = true;
    }
}
