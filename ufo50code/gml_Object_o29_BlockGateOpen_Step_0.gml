if (!instance_exists(o29_Game))
    exit;

if (o29_Game.state == o29_Game.STATE_LEVEL_GEN)
    exit;

image_index = type - 1;

if (close && !instance_place(x, y, o29__SolidObject))
{
    var gate = instance_create(x, y, o29_BlockGateClosed);
    
    with (gate)
        type = other.type;
    
    repeat (3)
    {
        var player = instance_place(x, y, o29_Player);
        
        if (!instance_exists(player))
            player = instance_place(x, y, o29_PlayerParachute);
        
        if (!instance_exists(player))
            player = instance_place(x, y, o29_Torpedo);
        
        if (!instance_exists(player))
            player = instance_place(x, y, o29_PlayerTurnToStone);
        
        with (player)
        {
            with (o29_Game)
                scrSfx(soundDamage, 50, false, false);
            
            if (controller == 1)
                scr29_Explode(s29_BodyPart);
            else
                scr29_Explode(s29_BodyPart2);
            
            instance_destroy();
        }
        
        player = instance_place(x, y, o29_PlayerDie);
        
        if (!instance_exists(player))
            player = instance_place(x, y + 4, o29_PlayerDead);
        
        if (!instance_exists(player))
            player = instance_place(x, y + 4, o29_PlayerDeadNoPlat);
        
        with (player)
        {
            if (sprite_index == s29_PlayerDie)
                scr29_Explode(s29_BodyPart);
            else
                scr29_Explode(s29_BodyPart2);
            
            instance_destroy();
        }
        
        player = instance_place(x, y, o29_TorpedoCrashed);
        
        with (player)
        {
            if (sprite_index == s29_TorpedoCrashed)
                scr29_Explode(s29_BodyPart);
            else
                scr29_Explode(s29_BodyPart2);
            
            instance_destroy();
        }
        
        var enemy = instance_place(x, y, o29_EnemyPatroller);
        
        if (!instance_exists(enemy))
            enemy = instance_place(x, y, o29_EnemyRammer);
        
        if (!instance_exists(enemy))
            enemy = instance_place(x, y, o29_EnemyFish);
        
        if (!instance_exists(enemy))
            enemy = instance_place(x, y, o29_EnemyDragon);
        
        if (!instance_exists(enemy))
            enemy = instance_place(x, y, o29_EnemyFlyer);
        
        if (!instance_exists(enemy))
            enemy = instance_place(x, y, o29_EnemyRoller);
        
        with (enemy)
            scr29_EnemyHit(99, scrOnScreenEx(16));
    }
    
    instance_destroy();
}
