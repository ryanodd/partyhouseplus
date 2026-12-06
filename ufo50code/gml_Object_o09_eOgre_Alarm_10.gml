if (o09__Game.sector == 11 && !o09__Game.stageEnd)
{
    obj = instance_create(2880, 720, o09_eKarate);
    obj.state = -2;
    minionGen += 1;
    
    if (minionGen < 5)
        alarm[10] = 360;
}
