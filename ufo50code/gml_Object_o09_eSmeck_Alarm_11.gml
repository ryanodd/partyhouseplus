if (!instance_exists(o09__Game))
    exit;

if (o09__Game.sector == 33)
{
    if (((minionGen * 2) - o09__Game.killCount) < 6)
    {
        if (minionGen == 0)
            obj = instance_create(2976, 1488, o09__eGrunt);
        else if (minionGen == 1)
            obj = instance_create(2976, 1488, o09_eClown);
        else
            obj = instance_create(2976, 1488, o09_eSkull);
        
        obj.state = -2;
        
        if (minionGen == 0)
            obj = instance_create(3536, 1488, o09_eBomber);
        else if (minionGen == 1)
            obj = instance_create(3536, 1488, o09_eKnifer);
        else
            obj = instance_create(3536, 1488, o09_eKarate);
        
        obj.state = -2;
    }
    
    minionGen += 1;
    
    if (minionGen < 3)
    {
        alarm[11] = 360;
    }
    else
    {
        minionGen = 0;
        alarm[11] = 1440;
    }
}
