distCounter += speed;

if (distCounter >= 64)
{
    with (o50_Game)
        scrSfx(soundBombExplode, 40, false, false);
    
    var explode = instance_create(x - 8, y - 8, o50_Explosion);
    
    with (explode)
    {
        damage = other.damage;
        team = other.team;
        targetHeight = other.targetHeight;
    }
    
    instance_destroy();
    exit;
}

if (team == 1)
    enemyTeam = 2;
else
    enemyTeam = 1;

height = scr50_GetElevation(x, y);
var victim = scr50_GetUnit(bbox_left, bbox_top, bbox_right, bbox_bottom, enemyTeam, -1, true, 1);

if (!verify(victim))
    victim = scr50_GetUnit(bbox_left, bbox_top + 16, bbox_right, bbox_bottom + 16, enemyTeam, -1, true, 2);

if (verify(victim))
{
    if (targetHeight == victim.height)
    {
        with (o50_Game)
            scrSfx(soundBombExplode, 40, false, false);
        
        var explode = instance_create(x - 8, y - 8, o50_Explosion);
        
        with (explode)
        {
            damage = other.damage;
            team = other.team;
            targetHeight = other.targetHeight;
        }
        
        instance_destroy();
        exit;
    }
}

victim = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, o50_Building, 0, 0);

if (verify(victim))
{
    with (o50_Game)
        scrSfx(soundBombExplode, 40, false, false);
    
    var explode = instance_create(x - 8, y - 8, o50_Explosion);
    
    with (explode)
    {
        damage = other.damage * 2;
        team = other.team;
        targetHeight = other.targetHeight;
    }
    
    instance_destroy();
    exit;
}

if (startHeight <= 1 && targetHeight <= 1 && height >= 2)
    instance_destroy();
