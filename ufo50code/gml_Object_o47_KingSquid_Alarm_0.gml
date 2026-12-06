var timer2Add = 30;

if (!inSequence)
{
    for (var i = 0; i <= 5; i++)
    {
        with (mySon[i])
        {
            sprite_index = s47_TentaclePartDark;
            mask_index = s47_NoMask;
            state = 0;
        }
    }
    
    var _sequencemax = 4;
    tentacleSequence = scrIRandom(_sequencemax);
    
    while (tentacleSequence == ptentacleSequence)
        tentacleSequence = scrIRandom(_sequencemax);
    
    ptentacleSequence = tentacleSequence;
    sequenceFlip = scrChoose(0, 1);
    
    if (!sequenceFlip)
    {
        arm0 = 0;
        arm1 = 1;
        arm2 = 2;
        arm3 = 3;
        arm4 = 4;
        arm5 = 5;
    }
    else
    {
        arm0 = 5;
        arm1 = 4;
        arm2 = 3;
        arm3 = 2;
        arm4 = 1;
        arm5 = 0;
    }
    
    inSequence = 1;
    sequenceCount = 0;
}

switch (tentacleSequence)
{
    case 0:
        soneasetimer = 30 + timer2Add;
        nextsontimer = 30 + timer2Add;
        
        switch (sequenceCount)
        {
            case 0:
                mySon[arm0].state = 1;
                mySon[arm1].state = 1;
                alarm[0] = nextsontimer;
                break;
            
            case 1:
                mySon[arm4].state = 1;
                mySon[arm5].state = 1;
                alarm[0] = 75 + timer2Add;
                break;
            
            case 2:
                mySon[arm0].alarm[0] = soneasetimer;
                mySon[arm1].alarm[0] = soneasetimer;
                mySon[arm4].alarm[0] = soneasetimer;
                mySon[arm5].alarm[0] = soneasetimer;
                alarm[1] = 60;
                break;
        }
        
        break;
    
    case 1:
        soneasetimer = 99 + timer2Add;
        nextsontimer = 45 + timer2Add;
        
        switch (sequenceCount)
        {
            case 0:
                mySon[arm0].state = 1;
                mySon[arm0].alarm[0] = soneasetimer;
                alarm[0] = nextsontimer;
                break;
            
            case 1:
                mySon[arm1].state = 1;
                mySon[arm1].alarm[0] = soneasetimer;
                alarm[0] = nextsontimer;
                break;
            
            case 2:
                mySon[arm2].state = 1;
                mySon[arm2].alarm[0] = soneasetimer;
                alarm[0] = nextsontimer;
                break;
            
            case 3:
                mySon[arm3].state = 1;
                mySon[arm3].alarm[0] = soneasetimer;
                alarm[0] = nextsontimer;
                break;
            
            case 4:
                mySon[arm4].state = 1;
                mySon[arm4].alarm[0] = soneasetimer;
                alarm[0] = nextsontimer;
                break;
            
            case 5:
                mySon[arm5].state = 1;
                mySon[arm5].alarm[0] = 120 + timer2Add;
                alarm[1] = 180;
                break;
        }
        
        break;
    
    case 2:
        soneasetimer = 99 + timer2Add;
        nextsontimer = 30 + timer2Add;
        
        switch (sequenceCount)
        {
            case 0:
                mySon[arm0].state = 1;
                mySon[arm5].state = 1;
                alarm[0] = nextsontimer;
                break;
            
            case 1:
                mySon[arm1].state = 1;
                mySon[arm4].state = 1;
                alarm[0] = nextsontimer;
                break;
            
            case 2:
                mySon[arm2].state = 1;
                alarm[2] = 240;
                alarm[1] = 180;
                break;
        }
        
        break;
    
    case 3:
        soneasetimer = 120 + timer2Add;
        nextsontimer = 10;
        
        switch (sequenceCount)
        {
            case 0:
                mySon[arm0].state = 1;
                alarm[0] = nextsontimer;
                break;
            
            case 1:
                mySon[arm1].state = 1;
                alarm[0] = nextsontimer;
                break;
            
            case 2:
                mySon[arm2].state = 1;
                alarm[0] = 60 + timer2Add;
                mySon[arm0].alarm[0] = soneasetimer;
                mySon[arm1].alarm[0] = soneasetimer;
                mySon[arm2].alarm[0] = soneasetimer;
                break;
            
            case 3:
                mySon[arm5].state = 1;
                alarm[0] = nextsontimer;
                break;
            
            case 4:
                mySon[arm4].state = 1;
                alarm[0] = nextsontimer;
                break;
            
            case 5:
                mySon[arm3].state = 1;
                alarm[1] = 120;
                alarm[2] = 240;
                break;
        }
        
        break;
    
    case 4:
        soneasetimer = 105 + timer2Add;
        nextsontimer = 72 + timer2Add;
        
        switch (sequenceCount)
        {
            case 0:
                mySon[arm0].state = 1;
                mySon[arm2].state = 1;
                mySon[arm4].state = 1;
                mySon[arm0].alarm[0] = soneasetimer;
                mySon[arm2].alarm[0] = soneasetimer;
                mySon[arm4].alarm[0] = soneasetimer;
                alarm[0] = nextsontimer;
                break;
            
            case 1:
                mySon[arm1].state = 1;
                mySon[arm3].state = 1;
                mySon[arm5].state = 1;
                mySon[arm1].alarm[0] = soneasetimer;
                mySon[arm3].alarm[0] = soneasetimer;
                mySon[arm5].alarm[0] = soneasetimer;
                alarm[0] = nextsontimer;
                break;
            
            case 2:
                mySon[arm0].state = 1;
                mySon[arm2].state = 1;
                mySon[arm4].state = 1;
                mySon[arm0].alarm[0] = soneasetimer;
                mySon[arm2].alarm[0] = soneasetimer;
                mySon[arm4].alarm[0] = soneasetimer;
                alarm[0] = nextsontimer;
                break;
            
            case 3:
                mySon[arm1].state = 1;
                mySon[arm3].state = 1;
                mySon[arm5].state = 1;
                alarm[2] = 240;
                alarm[1] = 180;
                break;
        }
        
        break;
}

sequenceCount++;
