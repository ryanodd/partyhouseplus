global.textboxExists = true;
depth = -1000;
fontHeight = 8;

if (global.currGameID == 39 && global.language == global.LANG_JAPANESE)
{
    if (room == rmTitleScreens)
        fontHeight = 8;
    else
        fontHeight = 12;
}

mashProtectionCount = 0;
drawBorder = true;
autoClose = false;
autoCloseCountMax = 120;
autoCloseCount = autoCloseCountMax;
fontType = 0;
width = 384;
height = 64;
alignCenter = false;
currStr = -1;
strCount = 1;
opened = false;
header = false;
headerStr = "HEADER";
xoff = 0;
yoff = 0;
alarm[11] = 1;
boxDiff = 16;
nextCharCount = 0;
nextCharCountMax = 10;

for (var i = 0; i < 3; i++)
    str[i] = "";

yesNo = -1;
yesNoSel = 1;
yesNoPosX = -1;
yesNoPosY = -1;
yesStr = scrStringManual("option_yes", 0);
noStr = scrStringManual("option_no", 0);
yesNoSprite = sMenuHand;
callerID = -4;
skipFrame = false;
currPlayer = 0;
scrInputClear();
muted = false;
soundText = -1;
soundNavi = -1;
soundNo = -1;
soundYes = -1;
soundTextPriority = 5;
soundNaviPriority = 10;
soundNoPriority = 15;
soundYesPriority = 20;
