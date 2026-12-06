if (!verify(o49_Game))
    exit;

event_inherited();

if (o49_Game.state == o49_Game.STATE_PLAY && o49_Game.clockStopped == false)
    rageCounter++;
else
    rageCounter = 0;

if (rageCounter > (RAGE_EXPIRE + 8))
    rageCounter = 0;

if (collision_rectangle(bbox_left + 1, bbox_top + 1, bbox_right - 1, bbox_bottom - 1, o49__Wall, 0, 0))
{
    with (o49_Game)
        scrSfx(soundEnemyDie1, 35);
    
    die = true;
}

var spike = collision_rectangle(bbox_left + 1, bbox_top + 1, bbox_right - 1, bbox_bottom - 1, o49_Spike, 0, 0);

if (verify(spike))
{
    if (spike.owner != id)
    {
        with (o49_Game)
            scrSfx(soundEnemyDie1, 35);
        
        die = true;
        
        with (spike)
            instance_destroy();
    }
}

if (die)
{
    var deathAnimation = instance_create(x, y, o49_EnemyDeath);
    
    if (verify(deathAnimation))
    {
        deathAnimation.sprite_index = sprite_index;
        deathAnimation.image_angle = image_angle;
        deathAnimation.depth = 100;
        deathAnimation.myColor = myColor;
    }
    
    instance_destroy();
}

if (splat)
{
    var fx = scrFX(s49_EnemyBlobSplat, 0.02, x, y);
    
    with (fx)
        depth = 100;
    
    instance_destroy();
}
