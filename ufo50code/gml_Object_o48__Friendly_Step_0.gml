if (!instance_exists(o48_Game))
{
    instance_destroy();
    exit;
}

var rang = instance_place(x, y, o48_Boomerang);

if (instance_exists(rang))
{
    with (o48_Game)
        scrSfx(soundEnemyHit, 45);
    
    provoked = true;
    
    if (!rang.returning)
    {
        rang.returning = true;
        rang.xSpeed = 0;
        rang.ySpeed = 0;
    }
}

var nail = instance_place(x, y, o48_Nail);

if (instance_exists(nail))
{
    with (o48_Game)
        scrSfx(soundEnemyHit, 45);
    
    provoked = true;
    
    with (nail)
    {
        scrFX(s48_EnemyDieSmall, 0.3, x, y);
        instance_destroy();
    }
}

var explosion = instance_place(x, y, o48_Explosion);

if (instance_exists(explosion))
{
    var r = scrIRandom(1);
    
    if (r == 1)
        provoked = true;
    else
        killed = true;
}

var shards = instance_place(x, y, o48_CrystalShards);

if (instance_exists(shards))
{
    with (shards)
        instance_destroy();
    
    killed = true;
}

var beam = instance_place(x, y, o48_ShrinkBeam);

if (instance_exists(beam))
{
    with (o48_Game)
        scrSfx(soundEnemyHit, 45);
    
    provoked = true;
    
    with (beam)
    {
        scrFX(s48_EnemyDieSmall, 0.3, x, y);
        instance_destroy();
    }
}

if (provoked || killed)
{
    with (o48__Friendly)
    {
        if (xPos == o48_Game.pX && yPos == o48_Game.pY)
        {
            var angrySelf = instance_create(x, y, o48__Enemy);
            angrySelf.hurtTimer = 18;
            angrySelf.sprite_index = sprite_index;
            angrySelf.visible = true;
            angrySelf.behavior = behavior;
            angrySelf.deathEvent = deathEvent;
            angrySelf.hp = hp;
            
            if (killed)
                angrySelf.hp = 0;
            
            angrySelf.moveSpeed = moveSpeed;
            angrySelf.damage = damage;
            angrySelf.resource = resource;
            angrySelf.shootDistance = shootDistance;
            angrySelf.shoot4Way = shoot4Way;
            angrySelf.xPos = xPos;
            angrySelf.yPos = yPos;
            instance_destroy();
        }
    }
}
