sceneCurr = -1;
sceneTime = 0;
messageCurr = 0;
endBehavior = array_create(0);

with (oCutsceneImage)
    instance_destroy();

with (oCutsceneText)
    instance_destroy();

with (oTextBox)
    instance_destroy();

switch (global.currCutscene)
{
    case UnknownEnum.Value_0:
    case UnknownEnum.Value_1:
        var _scr = scr06_Cutscenes;
        script_execute(_scr, global.currCutscene);
        break;
    
    case UnknownEnum.Value_2:
    case UnknownEnum.Value_3:
    case UnknownEnum.Value_4:
        var _scr = scr35_Cutscenes;
        script_execute(_scr, global.currCutscene);
        break;
    
    case UnknownEnum.Value_5:
    case UnknownEnum.Value_6:
    case UnknownEnum.Value_7:
    case UnknownEnum.Value_8:
        var _scr = scr45_Cutscenes;
        script_execute(_scr, global.currCutscene);
        break;
    
    default:
        scrExitToTitleScreen();
        instance_destroy();
        break;
}

event_user(0);
global.currCutscene = -1;

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_4,
    Value_5,
    Value_6,
    Value_7,
    Value_8
}
