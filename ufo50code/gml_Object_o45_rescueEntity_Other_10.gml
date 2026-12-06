var RESCUE = o45_rescueController;

switch (type)
{
    case UnknownEnum.Value_2:
        scr45_RescuePlayerBehavior();
        break;
    
    case UnknownEnum.Value_7:
        scr45_RescueGrenadier();
        break;
    
    case UnknownEnum.Value_4:
    case UnknownEnum.Value_3:
        scr45_RescuePatroller();
        break;
    
    case UnknownEnum.Value_5:
    case UnknownEnum.Value_6:
    case UnknownEnum.Value_10:
    case UnknownEnum.Value_9:
        scr45_RescueStationaryFoe();
        break;
    
    case UnknownEnum.Value_8:
        hp -= 1;
        break;
    
    case UnknownEnum.Value_0:
        asleep = 0;
        
        if (hp <= 0)
        {
            o45__Game.state = -99;
            o45__Game.miscCount = 160;
            instance_destroy();
        }
        
        break;
    
    default:
        break;
}

enum UnknownEnum
{
    Value_0,
    Value_2 = 2,
    Value_3,
    Value_4,
    Value_5,
    Value_6,
    Value_7,
    Value_8,
    Value_9,
    Value_10
}
