if (!nullDeath)
{
    if (big)
    {
        scrSfx(sfx_explosion01, 60);
        var fx = instance_create(x, y, o17_ExplosionGen);
        fx.type = 10;
        var corpse = instance_create(x, y, o17_EnemyDead);
        corpse.sprite_index = sprite_index;
        corpse.image_index = image_index;
        instance_create(x, y, o17_fullEGG);
    }
    else
    {
        for (var i = 0; i < 6; i++)
            mute(soundExplode[i]);
        
        scrSfx(soundExplode[scrIRandomRange(0, 5)], 30);
        var fx = instance_create(x, y, o17_ExplosionGen);
        fx.type = scrChoose(0, 0, 0, 0, 0, 0, 1, 1, 2, 3, 3, 4);
        var obj = instance_create(x, y, o17_EGG);
        
        if (o17__Game.currEgg == 0)
        {
            obj.val = 1;
            obj.sprite_index = s17_E;
        }
        else
        {
            obj.val = 2;
            obj.sprite_index = s17_G;
        }
        
        with (o17__Game)
        {
            currEgg++;
            
            if (currEgg > 2)
                currEgg = 0;
        }
    }
    
    o17__Game.myScore += scoreVal * o17__Game.multiplier;
}
