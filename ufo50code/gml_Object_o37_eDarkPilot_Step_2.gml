event_inherited();

if (hp > 0 && damageTaken > 110 && tauntNum < 5)
{
    if (!taunt)
    {
        if (sprite_index != s37_eDarkPilotSpin)
        {
            taunt = true;
            tauntNum++;
            direction = 270;
            dir = 1;
            blink = 0;
            
            with (o37_Player)
                canCheck = false;
            
            scrDrawTextBoxSplit(scrString("nozzlo_taunt_" + string(tauntNum)));
            
            with (oTextBox)
            {
                mashProtectionCount = 60;
                
                if (verify(o37_Game))
                {
                    soundText = o37_Game.soundTextDefault;
                    soundNavi = o37_Game.soundTextNavi;
                }
                
                height = 48;
            }
        }
    }
    else if (taunt && !instance_exists(oTextBox))
    {
        o37_Game.nozzloLoc = rand(0, 8);
        
        if (o37_Game.nozzloLoc == currLoc)
        {
            o37_Game.nozzloLoc += 1;
            
            if (o37_Game.nozzloLoc > 8)
                o37_Game.nozzloLoc = 0;
        }
        
        if (o37_Game.nozzloLoc == 0)
            obj = instance_create(144, 1136, o37_eDarkPilot);
        else if (o37_Game.nozzloLoc == 1)
            obj = instance_create(208, 256, o37_eDarkPilot);
        else if (o37_Game.nozzloLoc == 2)
            obj = instance_create(592, 1952, o37_eDarkPilot);
        else if (o37_Game.nozzloLoc == 3)
            obj = instance_create(1728, 1824, o37_eDarkPilot);
        else if (o37_Game.nozzloLoc == 4)
            obj = instance_create(2016, 1120, o37_eDarkPilot);
        else if (o37_Game.nozzloLoc == 5)
            obj = instance_create(3072, 160, o37_eDarkPilot);
        else if (o37_Game.nozzloLoc == 6)
            obj = instance_create(3184, 1056, o37_eDarkPilot);
        else if (o37_Game.nozzloLoc == 7)
            obj = instance_create(3904, 400, o37_eDarkPilot);
        else if (o37_Game.nozzloLoc == 8)
            obj = instance_create(3840, 2032, o37_eDarkPilot);
        
        obj.hp = hp;
        obj.tauntNum = tauntNum;
        obj.currLoc = o37_Game.nozzloLoc;
        instance_deactivate_object(obj);
        instance_create(x - 16, y - 16, oFX_CloudPuff);
        instance_create(x + 16, y - 16, oFX_CloudPuff);
        instance_create(x - 16, y + 16, oFX_CloudPuff);
        instance_create(x + 16, y + 16, oFX_CloudPuff);
        instance_destroy();
    }
}
