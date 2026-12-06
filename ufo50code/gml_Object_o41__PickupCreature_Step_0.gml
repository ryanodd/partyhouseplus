if (!disableMovement)
    event_inherited();

if (gravityOn)
{
    var spring = instance_place(x, y + 1, o41__Spring);
    
    if (deltaY > 0 && verify(spring))
    {
        with (o41_Game)
            scrSfx(soundSpring, 50);
        
        deltaY = -4 * spring.bounceStrength;
        spring.animationTimer = 30;
    }
}

if (poisoned && !immune)
{
    willExplode = true;
    poisonTimer++;
    
    if ((poisonTimer % 64) == 0)
        hp *= 0.9;
    
    if (hp < 0.0001)
        hp = 0;
    
    var poisonVictim = collision_rectangle(bbox_left - 8, bbox_top - 16, bbox_right + 8, bbox_bottom + ADDITIONAL_HEIGHT + 1, o41__PickupCreature, 0, 1);
    
    with (poisonVictim)
    {
        if (!immune)
            poisoned = true;
    }
}

var shrap = scrJPlat_CollisionJT(o41_Shrapnel);

if (verify(shrap))
{
    if (shrap.poisoned && !immune)
        poisoned = true;
}

if (poisoned && !immune)
{
    hp -= 0.003;
    underControl = false;
}

if (!ignoreThrown)
{
    var thrownObject = -4;
    
    with (o41__Thrown)
    {
        if (rectangle_in_rectangle(bbox_left, bbox_top - 1, bbox_right, bbox_bottom + ADDITIONAL_HEIGHT + 1, other.bbox_left, other.bbox_top - 1, other.bbox_right, other.bbox_bottom + other.ADDITIONAL_HEIGHT + 1))
            thrownObject = id;
    }
    
    if (verify(thrownObject))
    {
        if (!hurtTimer && thrownObject.owner != id && !thrownObject.dormant)
        {
            if (!vulnerable && !collideTimer)
            {
                with (o41_Game)
                    scrSfx(soundEnemyInvulnerable, 50);
                
                thrownObject.critical = false;
            }
            
            if (thrownObject.vulnerable)
            {
                if (thrownObject.category == CAT_CREATURE)
                    thrownObject.hp -= thrownObject.throwDamage;
                else
                    thrownObject.hp -= 1;
                
                thrownObject.underControl = false;
                
                if (stopCritical)
                    thrownObject.critical = false;
            }
            
            if (vulnerable || thrownObject.poisoned)
            {
                underControl = false;
                
                if (!thrownObject.hasFFramed)
                {
                    scrFFrame(12);
                    thrownObject.hasFFramed = true;
                }
                
                if (thrownObject.poisoned)
                {
                    poisoned = true;
                }
                else if (!thrownObject.explosive)
                {
                    if (scr41_OnScreen(id))
                    {
                        with (o41_Game)
                            scrSfx(soundEnemyDamage, 50);
                    }
                    
                    hp -= thrownObject.throwDamage;
                    hurtTimer = 32;
                    scrFlickerInit(id);
                }
            }
            
            if (hp > 0 && thrownObject.hp > 0 && !collideTimer)
            {
                if (vulnerable)
                {
                    if (thrownObject.deltaX > 0)
                        deltaX = 2;
                    else
                        deltaX = -2;
                    
                    deltaY = -1;
                    
                    if (thrownObject.deltaX > 0)
                        thrownObject.deltaX = -2;
                    else
                        thrownObject.deltaX = 2;
                    
                    thrownObject.deltaY = -1;
                }
                else
                {
                    thrownObject.deltaX *= -0.5;
                }
                
                collideTimer = 8;
            }
        }
    }
}

if (collideTimer)
    collideTimer--;

var proj = scrJPlat_CollisionJT(o41__Projectile);

if (verify(proj) && !hurtTimer)
{
    if (acidImmune && proj.object_index == o41_AcidDrop)
    {
        with (proj)
            instance_destroy();
    }
    else if (proj.owner != id)
    {
        if (vulnerable)
        {
            if (scr41_OnScreen(id))
            {
                with (o41_Game)
                    scrSfx(soundEnemyDamage, 50);
            }
            
            hurtTimer = 16;
            hp -= proj.damage;
            
            with (proj)
                instance_destroy();
        }
        else
        {
            with (o41_Game)
                scrSfx(soundEnemyInvulnerable, 50);
            
            with (proj)
                instance_destroy();
        }
    }
}

var slime = collision_rectangle(bbox_left, bbox_top - 1, bbox_right, bbox_bottom + ADDITIONAL_HEIGHT, o41_SlimeHazard, 0, 1);

if (verify(slime) && !hurtTimer && vulnerable && !immune)
{
    hurtTimer = 16;
    scrFlickerInit(id);
    hp -= 0.5;
    willExplode = true;
    underControl = false;
    
    if (slime.object_index == o41_SlimeHazardCave)
        spawnObj = o41_Enemy7Cave;
}

var explode = scrJPlat_CollisionJT(o41_Explosion);

if (verify(explode) && !hurtTimer && !explosionSafe)
{
    if (explode.damage > 0)
    {
        if (!vulnerable)
        {
            explode.damage = 0;
        }
        else
        {
            hurtTimer = 32;
            scrFlickerInit(id);
            hp -= explode.damage;
            explode.damage = 0;
            underControl = false;
        }
    }
}

var pointy = scrJPlat_CollisionJT(o41_Enemy6DamageZone);

if (verify(pointy) && !hurtTimer && vulnerable)
{
    if (pointy.owner != id)
    {
        hurtTimer = 32;
        scrFlickerInit(id);
        hp -= pointy.damage;
        underControl = false;
        
        if (scr41_OnScreen(id))
        {
            with (o41_Game)
                scrSfx(soundEnemyDamage, 50);
        }
    }
}

var plas = scrJPlat_CollisionJT(o41_PlasmoidFighterDamageZone);

if (verify(plas) && !hurtTimer && vulnerable)
{
    if (plas.owner != id)
    {
        hurtTimer = 32;
        scrFlickerInit(id);
        hp -= plas.damage;
        underControl = false;
        
        if (scr41_OnScreen(id))
        {
            with (o41_Game)
                scrSfx(soundEnemyDamage, 50);
        }
    }
}

var mini = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom + ADDITIONAL_HEIGHT + 1, o41_Mini, 0, 1);

if (verify(mini) && verify(global.mmObj))
{
    if (global.mmObj.on && global.mmObj.melee)
    {
        if ((bboxBottom() + ADDITIONAL_HEIGHT) < (mini.bbox_top + global.mmObj.carryHeight + 10))
        {
            hurtTimer = 32;
            scrFlickerInit(id);
            hp -= global.mmObj.throwDamage;
            underControl = false;
            
            if (scr41_OnScreen(id))
            {
                with (o41_Game)
                    scrSfx(soundEnemyDamage, 50);
            }
        }
    }
}

if (hurtTimer)
{
    hurtTimer--;
    isFlickering = true;
}
else if (poisoned && !immune)
{
    isFlickering = true;
}
else
{
    isFlickering = false;
}

if (hp <= 0)
{
    if (object_index == o41_Max)
    {
        var die = instance_create(x, y, o41_DyingMax);
        die.faceDirection = faceDirection;
        
        with (o41_Game)
        {
            maxX = 232;
            
            if (eventTracker[EVENT_KING_EXPAND])
                maxX -= 32;
            
            maxY = 148;
            maxRoom = rm41_Regular;
            maxDir = LEFT;
            maxHomeX = maxX;
            maxHomeY = maxY;
            maxHomeRoom = maxRoom;
            maxHomeDir = maxDir;
        }
        
        instance_destroy();
        exit;
    }
    else
    {
        if (spawnObj != -4)
        {
            repeat (spawnCount)
            {
                var child = instance_create(x + spawnShiftX, y + spawnShiftY, spawnObj);
                
                with (child)
                {
                    if (category == CAT_CREATURE)
                        hurtTimer = 32;
                    
                    if (!category)
                        image_xscale = other.faceDirection;
                    
                    image_index = other.spawnImage;
                    seed = other.seed;
                }
            }
        }
        
        if (willExplode)
        {
            if (!noShards)
                scr41_ObjectExplode(id);
        }
        else
        {
            var die = instance_create(x, y, o41_DyingCreature);
            die.sprite_index = sprite;
            die.image_index = image;
            die.image_xscale = faceDirection;
            die.gravityTimer = 30;
        }
        
        if (stayDead)
            scr41_ObjectRemove(id);
        
        instance_destroy();
        exit;
    }
}

if (destroyOutsideRoom)
{
    if (y >= (room_height + 16) || y <= -64 || x <= -16 || x >= (room_width + 16))
    {
        if (stayDead)
            scr41_ObjectRemove(id);
        
        instance_destroy();
        exit;
    }
}
