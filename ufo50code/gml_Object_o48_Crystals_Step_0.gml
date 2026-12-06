if (hurtTimer)
{
    isFlickering = true;
    hurtTimer--;
}
else
{
    scrFlickerInit(id);
}

var explosion = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom + 16, o48_Explosion, 0, 1);

if (instance_exists(explosion))
{
    for (var i = 0; i < 360; i += 15)
    {
        var shard = instance_create(x + 16, y + 24, o48_CrystalShards);
        shard.direction = i;
        shard.speed = 6;
        shard.damage = 5;
    }
    
    instance_destroy();
    exit;
}

var triggerShard = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom + 16, o48_CrystalShards, 0, 1);

if (instance_exists(triggerShard))
{
    if (triggerShard.damage > 0)
    {
        for (var i = 0; i < 360; i += 15)
        {
            var shard = instance_create(x + 16, y + 24, o48_CrystalShards);
            shard.direction = i;
            shard.speed = 7;
            shard.damage = 5;
        }
        
        instance_destroy();
        exit;
    }
}

var beam = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom + 16, o48_ShrinkBeam, 0, 1);

if (instance_exists(beam))
{
    hp--;
    hurtTimer = 24;
    
    if (hp > 0)
    {
        with (o48_Game)
            scrSfx(soundEnemyHit, 45);
    }
    
    with (beam)
    {
        scrFX(s48_EnemyDieSmall, 0.3, x, y);
        instance_destroy();
    }
    
    if (hp == 0)
    {
        with (o48_Game)
            scrSfx(soundShrunkDown, 65);
        
        var newTree = instance_create(x, y, o48_Tree);
        newTree.crystalRevertTimer = 600;
        newTree.sprite_index = s48_MorphedCrystals;
        newTree.visible = true;
        instance_destroy();
        exit;
    }
}

if (hp <= 0)
{
    with (o48_Game)
        scrSfx(soundCrystalsShatter, 65);
    
    instance_create(x + 8, y + 8, o48_CrystalShards);
    instance_create(x + 8, y + 24, o48_CrystalShards);
    instance_create(x + 24, y + 8, o48_CrystalShards);
    instance_create(x + 24, y + 24, o48_CrystalShards);
    instance_create(x + 8, y + 40, o48_CrystalShards);
    instance_create(x + 24, y + 40, o48_CrystalShards);
    instance_destroy();
}
