if (!nullDeath)
{
    for (var i = 0; i < 5; i++)
        mute(soundBreak[i]);
    
    scrSfx(soundBreak[scrIRandomRange(0, 4)], 29);
    
    if (big)
    {
        instance_create(x, y, o17_fullEGG);
    }
    else
    {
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
            currEgg += 1;
            
            if (currEgg > 2)
                currEgg = 0;
        }
    }
    
    o17__Game.myScore += scoreVal * o17__Game.multiplier;
}
