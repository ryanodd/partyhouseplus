if (!verify(o30_Game))
    exit;

event_inherited();
var mine = instance_place(x, y, o30_Landmine);

if (verify(mine))
{
    if (lured)
    {
        deltaX *= 0.5;
        deltaY *= 0.5;
    }
}

if (harmlessTimer)
{
    isFlickering = true;
    harmlessTimer--;
}

if (hurtTimer)
{
    isFlickering = true;
    hurtTimer--;
}

if (flashTimer)
{
    isFlickering = true;
    flashTimer--;
}

if (!harmlessTimer && !hurtTimer && !flashTimer)
    isFlickering = false;

var lava = instance_place(x, y, o30_Lava);

if (!lavaProof && verify(lava) && !hurtTimer && !flashTimer && !harmlessTimer)
{
    hp -= 0.25;
    flashTimer = 8;
}

var explosion = collision_rectangle(x + SHOT_MASK_LEFT, y + SHOT_MASK_TOP, x + SHOT_MASK_RIGHT, y + SHOT_MASK_BOT, o30_ExplosionRound, 0, 0);

if (verify(explosion) && !hurtTimer && !harmlessTimer)
{
    hurtTimer = 20;
    var pushDir = point_direction(explosion.x, explosion.y, x, y);
    
    if (!IS_BOSS)
    {
        deltaX += (4 * dcos(pushDir));
        deltaY -= (4 * dsin(pushDir));
        hp -= 12;
    }
    else
    {
        hp -= 5;
    }
}

var shot = collision_rectangle(x + SHOT_MASK_LEFT, y + SHOT_MASK_TOP, x + SHOT_MASK_RIGHT, y + SHOT_MASK_BOT, o30_BasicShot, 0, 0);

if (verify(shot) && !hurtTimer && !harmlessTimer)
{
    if (shot.ignoreThisID != id)
    {
        hp -= shot.damage;
        
        if (hp > 0)
            scrSfx(o30_Game.soundEnemyHit, 40);
        
        hurtTimer = 8;
        var pushDir = point_direction(0, 0, shot.deltaX, shot.deltaY);
        
        if (!IS_BOSS)
        {
            deltaX += (shot.SHOOT_PUSH * dcos(pushDir));
            deltaY -= (shot.SHOOT_PUSH * dsin(pushDir));
        }
        
        with (o30_BasicShot)
        {
            if (groupID == shot.groupID)
                ignoreThisID = other.id;
        }
        
        if (shot.SHOOT_THROUGH)
        {
            shot.SHOOT_THROUGH = false;
        }
        else
        {
            with (shot)
                instance_destroy();
        }
    }
}

if (hp <= 0)
{
    if (EXPLODE_ON_DEATH)
    {
        scrSfx(o30_Game.soundBombExplode, 70);
        scrFFrame(10);
        instance_create(x, y, o30_ExplosionRound);
        
        for (var i = 0; i < 360; i += 45)
            instance_create(round(x + (32 * dcos(i))), round(y - (32 * dsin(i))), o30_ExplosionRound);
    }
    else if (object_index != o30_Whale)
    {
        scrSfx(o30_Game.soundEnemyDie, 50);
        var die = scrFX(s30_EnemyDie, 0.2, x, y + 12);
        
        with (die)
            depth = other.depth;
    }
    
    if (object_index == o30_Whale)
    {
        if (hp < -5)
            o30_Game.kills++;
    }
    else if (object_index == o30_WhaleChild)
    {
        var siblingAlive = false;
        
        with (o30_WhaleChild)
        {
            if (id != other.id && parent == other.parent)
                siblingAlive = true;
        }
        
        if (!siblingAlive)
            o30_Game.kills++;
    }
    else
    {
        o30_Game.kills++;
    }
    
    instance_destroy();
}
