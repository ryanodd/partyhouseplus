if (!scrOnScreenEx(64))
    instance_destroy();

var wall = instance_place(x, y, oJPlat___Wall);

if (instance_exists(wall))
{
    if (wall.id != origin)
    {
        if (direction == 180)
            scrFX(s29_LaserBurst, 1, x - 4, y);
        else
            scrFX(s29_LaserBurst, 1, x + 4, y);
        
        instance_destroy();
        exit;
    }
}

var enemy = instance_place(x, y, oJPlat_PatrollerNS);

if (!instance_exists(enemy))
    enemy = instance_place(x, y, oJTopDown__Object);

if (!instance_exists(enemy))
    enemy = instance_place(x, y, o29_EnemyFlyer);

if (instance_exists(enemy))
{
    var credit;
    
    if (enemy.object_index != o29_EnemyRoller)
        credit = true;
    else
        credit = false;
    
    with (enemy)
        scr29_EnemyHit(1, credit);
    
    if (direction == 180)
        scrFX(s29_LaserBurst, 1, x - 4, y);
    else
        scrFX(s29_LaserBurst, 1, x + 4, y);
    
    scrFFrame(8);
    instance_destroy();
    exit;
}

var player = instance_place(x, y, o29_Player);

if (!instance_exists(player))
    player = instance_place(x, y, o29_Torpedo);

if (instance_exists(player))
{
    if (!player.invincibility)
    {
        with (o29_Game)
            scrSfx(soundDamage, 50, false, false);
        
        with (player)
        {
            if (controller == 1)
                scr29_Explode(s29_BodyPart);
            else
                scr29_Explode(s29_BodyPart2);
            
            instance_destroy();
        }
        
        scrFFrame(8);
        
        if (direction == 180)
            scrFX(s29_LaserBurst, 1, x - 4, y);
        else
            scrFX(s29_LaserBurst, 1, x + 4, y);
        
        instance_destroy();
        exit;
    }
}
