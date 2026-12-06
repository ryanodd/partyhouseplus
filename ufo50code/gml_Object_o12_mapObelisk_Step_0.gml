if (!instance_exists(oTextBox))
{
    if (activate)
    {
        if (broken == 1)
        {
            scrDrawTextBoxSplit(scrString("obelisk_01"));
            activate = false;
        }
        else if (scr12_InvCheckFor("HAMMER"))
        {
            if (num == 1)
                o12__Game.storyObelisk1 = 1;
            else if (num == 2)
                o12__Game.storyObelisk2 = 1;
            else
                o12__Game.storyObelisk3 = 1;
            
            if (o12__Game.storyObelisk1 == 1 && o12__Game.storyObelisk2 == 1 && o12__Game.storyObelisk3 == 1)
            {
                if (convo == 0)
                    scrDrawTextBoxSplit(scrString("obelisk_02"));
                else if (convo == 1)
                    scrDrawTextBoxOpenedSplit(scrString("obelisk_03"));
                
                if (convo < 1)
                {
                    convo++;
                }
                else
                {
                    convo = 0;
                    activate = false;
                    scr12_InvRemove("HAMMER");
                    
                    with (o12_mapBarrier)
                        instance_destroy();
                    
                    with (instance_nearest(x, y, o12_mapNoFly))
                        instance_destroy();
                    
                    broken = 1;
                    o12__Game.story = 24;
                }
            }
            else
            {
                scrDrawTextBoxSplit(scrString("obelisk_04"));
                broken = 1;
                
                with (instance_nearest(x, y, o12_mapNoFly))
                    instance_destroy();
                
                activate = false;
            }
        }
        else
        {
            scrDrawTextBoxSplit(scrString("obelisk_05"));
            activate = false;
        }
    }
}
