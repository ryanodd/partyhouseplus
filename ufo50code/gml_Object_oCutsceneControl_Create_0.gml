depth = -100;
state = 0;
sceneCurr = -1;
sceneTime = 0;
messageCurr = -1;
playDirection = 1;
playLooped = 0;
textBoxPresent = false;
screenWidth = 384;
screenHeight = 216;
image_depth = -900;
canSkip = true;
skipfull = false;
skipping = 0;
slideTime = -1;
endBehavior = array_create(0);
musicPersists = false;
topLeftX = 0;
topLeftY = 0;
exitToTitleScreen = false;

if (global.currCutscene == -1)
{
    switch (global.currGameID)
    {
        case 6:
            global.currCutscene = UnknownEnum.Value_0;
            break;
        
        case 35:
            global.currCutscene = UnknownEnum.Value_2;
            break;
        
        case 45:
            global.currCutscene = UnknownEnum.Value_5;
            break;
    }
}

event_user(1);
scrInputClear();

enum UnknownEnum
{
    Value_0,
    Value_2 = 2,
    Value_5 = 5
}
