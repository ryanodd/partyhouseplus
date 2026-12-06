if (!instance_exists(o29_Game))
    exit;

if (state == STATE_BIRD)
{
    if (!hurtTimer)
    {
        timer++;
        
        if ((timer % 8) == 0 && timer < 500)
        {
            if (imageBird == 1)
                imageBird = 2;
            else
                imageBird = 1;
        }
        
        if (timer >= 500)
        {
            imageBird = 3;
            
            if (timer == 500)
            {
                with (o29_Game)
                    scrSfx(soundBossJawOpen, 40);
            }
            
            if (timer == 620)
            {
                with (o29_Game)
                    scrSfx(soundBossShoot, 70);
                
                timer = 0;
                var xPos = 272;
                var yPos = 2600;
                var energyBall = instance_create(xPos, yPos, o29_BossEnergyBall);
                
                with (energyBall)
                {
                    speed = 2;
                    direction = 195;
                }
                
                energyBall = instance_create(xPos, yPos, o29_BossEnergyBall);
                
                with (energyBall)
                {
                    speed = 2;
                    direction = 210;
                }
                
                energyBall = instance_create(xPos, yPos, o29_BossEnergyBall);
                
                with (energyBall)
                {
                    speed = 2;
                    direction = 225;
                }
                
                energyBall = instance_create(xPos, yPos, o29_BossEnergyBall);
                
                with (energyBall)
                {
                    speed = 2;
                    direction = 240;
                }
                
                energyBall = instance_create(xPos, yPos, o29_BossEnergyBall);
                
                with (energyBall)
                {
                    speed = 2;
                    direction = 255;
                }
            }
        }
        
        with (o29_ExplosionSmall)
        {
            if (y <= 2616)
            {
                var boss = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, other, 1, 1);
                
                with (boss)
                {
                    scrFFrame(8);
                    hurtTimer = 48;
                }
            }
        }
        
        with (o29_Torpedo)
        {
            if (y <= 2616)
            {
                var boss = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, other, 1, 1);
                
                with (boss)
                {
                    with (o29_Game)
                        scrSfx(soundDamageBossBird, 85);
                    
                    scrFFrame(8);
                    hurtTimer = 48;
                }
            }
        }
    }
    else
    {
        imageBird = 3;
        hurtTimer--;
        
        if (hurtTimer == 0)
        {
            imageBird = 4;
            imageMan = 6;
            state = STATE_MAN;
            timer2 = 0;
        }
    }
}

if (state == STATE_MAN)
{
    if (!hurtTimer2)
    {
        timer++;
        
        if (timer2 <= 72 || timer2 >= 400)
            timer2++;
        
        if (timer2 >= 40 && timer2 <= 512)
        {
            if (timer2 == 40)
            {
                imageMan = 8;
                
                with (o29_Game)
                    scrSfx(soundBossJawOpen, 40);
            }
            
            if (timer2 == 72)
                imageMan = 9;
            
            if (timer2 == 448)
                imageMan = 8;
            
            if (timer2 == 480)
                imageMan = 6;
            
            if (timer2 == 512)
            {
                repeat (3)
                {
                    var block = collision_rectangle(272, 2688, 320, 2720, o29__SolidObject, 0, 1);
                    
                    with (block)
                    {
                        scr29_Explode(s29_BodyPartStone);
                        instance_destroy();
                    }
                }
                
                imageMan = 5;
                imageBird = 1;
                state = STATE_BIRD;
            }
        }
        else if (timer >= 8)
        {
            timer = 0;
            
            if (imageMan == 6)
                imageMan = 7;
            else
                imageMan = 6;
        }
    }
    else
    {
        imageMan = 8;
        hurtTimer2--;
        
        if (hurtTimer2 == 0)
        {
            imageMan = 5;
            imageBird = 1;
            state = STATE_BIRD;
            timer = 0;
        }
    }
    
    if (hp <= 0)
    {
        with (o29_Game)
            scrSfx(soundBossDie, 85);
        
        state = STATE_DYING;
        hurtTimer = 240;
        hurtTimer2 = 240;
        
        with (o29_BossNest)
            onFire = true;
        
        with (o29_Plant)
            onFire = true;
        
        with (o29_PlantBody)
            onFire = true;
        
        var offset = 0;
        
        with (o29_BossSmallBlock)
        {
            destroyTimer = 208 + offset;
            offset += 8;
        }
    }
}

with (o29_Player)
{
    var boss = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, other, 1, 1);
    
    if (instance_exists(boss))
    {
        with (o29_Game)
            scrSfx(soundDamage, 50, false, false);
        
        scr29_Explode(s29_BodyPartStone);
        instance_destroy();
    }
}

with (o29_Torpedo)
{
    var boss = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, other, 1, 1);
    
    if (instance_exists(boss))
    {
        if (y < 2704 || y > 2720 || (other.imageMan != 9 && other.imageMan != 8))
        {
            with (o29_Game)
                scrSfx(soundDamage, 50, false, false);
            
            if (controller == 1)
                scr29_Explode(s29_BodyPart);
            else
                scr29_Explode(s29_BodyPart2);
            
            instance_destroy();
        }
    }
}

with (o29_PlayerTurnToStone)
{
    var boss = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, other, 1, 1);
    
    if (instance_exists(boss))
    {
        if (y < 2704 || y > 2720 || (other.imageMan != 9 && other.imageMan != 8))
        {
            with (o29_Game)
                scrSfx(soundDamage, 50, false, false);
            
            if (controller == 1)
                scr29_Explode(s29_BodyPart);
            else
                scr29_Explode(s29_BodyPart2);
            
            instance_destroy();
        }
    }
}

with (o29_Torpedo)
{
    if (x >= 312)
    {
        instance_destroy();
        
        if (!onFire && !plantDisease)
        {
            scrFFrame(8);
            other.hurtType = other.HURT_NORMAL;
            other.hurtTimer2 = 96;
            other.hp--;
            other.timer2 = 400;
            
            if (other.hp > 0)
            {
                with (o29_Game)
                    scrSfx(soundDamageBossMan, 85);
            }
        }
        else if (onFire)
        {
            scrFFrame(8);
            other.hurtType = other.HURT_FIRE;
            other.hurtTimer2 = 96;
            other.hp -= 5;
            
            if (other.hp > 0)
            {
                with (o29_Game)
                    scrSfx(soundDamageBossMan, 85);
            }
        }
        else if (plantDisease)
        {
            scrFFrame(8);
            other.hurtType = other.HURT_NORMAL;
            other.hurtTimer2 = 96;
            other.hp -= 1;
            
            if (other.hp > 0)
            {
                with (o29_Game)
                    scrSfx(soundDamageBossMan, 85);
            }
        }
    }
}

with (o29_TorpedoCrashed)
{
    if (x >= 312)
    {
        instance_destroy();
        
        if (!onFire && !plantDisease)
        {
            scrFFrame(8);
            other.hurtType = other.HURT_NORMAL;
            other.hurtTimer2 = 96;
            other.hp--;
            other.timer2 = 400;
            
            if (other.hp > 0)
            {
                with (o29_Game)
                    scrSfx(soundDamageBossMan, 85);
            }
        }
        else if (onFire)
        {
            scrFFrame(8);
            other.hurtType = other.HURT_FIRE;
            other.hurtTimer2 = 96;
            other.hp -= 5;
            
            if (other.hp > 0)
            {
                with (o29_Game)
                    scrSfx(soundDamageBossMan, 85);
            }
        }
        else if (plantDisease)
        {
            scrFFrame(8);
            other.hurtType = other.HURT_NORMAL;
            other.hurtTimer2 = 96;
            other.hp -= 1;
            
            if (other.hp > 0)
            {
                with (o29_Game)
                    scrSfx(soundDamageBossMan, 85);
            }
        }
    }
}

if (state == STATE_DYING)
{
    imageBird = 3;
    imageMan = 9;
    hurtTimer--;
    hurtTimer2--;
    
    if (hurtTimer == 0)
        instance_destroy();
}

if (hurtTimer || hurtTimer2)
    set_view(scrIRandomRange(-2, 2), 2560 + scrIRandomRange(-2, 2));
else if (o29_Game.lvl == 11)
    set_view(0, 2560);

if (hurtTimer2 && (hurtTimer2 % 5) == 0 && hurtType == HURT_FIRE)
{
    repeat (8)
    {
        var xOffset = scrIRandomRange(bbox_left - x, bboxRight() - x);
        var yOffset;
        
        if (hp <= 0)
            yOffset = scrIRandomRange(bbox_top - y - 2, bboxBottom() - y - 2);
        else
            yOffset = scrIRandomRange(64, bboxBottom() - y - 2);
        
        var flame = instance_create(x + xOffset, y + yOffset, o29_FlameFX);
        
        if (instance_exists(flame))
        {
            flame.owner = id;
            flame.xOffset = xOffset;
            flame.yOffset = yOffset;
            flame.depth = depth - 1;
        }
    }
}

if (hurtTimer2 && (hurtTimer2 % 5) == 0 && hurtType == HURT_PLANT)
{
    repeat (2)
    {
        var xOffset = scrIRandomRange(bbox_left - x, bboxRight() - x);
        var yOffset;
        
        if (hp <= 0)
            yOffset = scrIRandomRange(bbox_top - y - 2, bboxBottom() - y - 2);
        else
            yOffset = scrIRandomRange(64, bboxBottom() - y - 2);
        
        scr29_Shrapnel(s29_PlantPart, x + xOffset, y + yOffset, 3, -2, 1, -4);
    }
}

if (hurtTimer && hurtTimer2 && (hurtTimer2 % 5) == 0)
{
    repeat (8)
    {
        var xOffset = scrIRandomRange(bbox_left - x, bboxRight() - x);
        var yOffset = scrIRandomRange(bbox_top - y - 2, bboxBottom() - y - 2);
        var explode = instance_create(x + xOffset, y + yOffset, o29_ExplosionSmallEnemy);
        
        if (instance_exists(explode))
        {
            explode.owner = id;
            explode.xOffset = xOffset;
            explode.yOffset = yOffset;
        }
    }
}
