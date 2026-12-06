depth = -1;
style = 0;
autoPlay = false;
skippable = false;
slowSkip = false;
blackBG = false;
state = 0;
substate = 0;
skipCount = 0;
fontType = 0;
fontCustom = global.fontDefault;
fontCustomWidth = 8;
fontHeight = 8;
fontColor = 16777215;
miscCount = 0;
scrInputClear();
image = -99;
currImage = 0;
imageEnd = 1;
imageCount = 0;
fadeCountMax = 15;
fadeCountBlack = 30;
fadeCount = fadeCountBlack;
imageFrame = 0;
imageMax = 20;

for (var i = 0; i < imageMax; i++)
    imageLen[i] = 1;

currText = 0;
textMax = 20;
textAdvance = 5;
textFadeSpeed = 20;

for (var i = 0; i < textMax; i++)
{
    str1[i] = "";
    str2[i] = "";
    str3[i] = "";
}

scrollMax = 30;
scrollLines = 8;
scrollX = 48;
scrollY = 216;
scrollYdec = 0;
scrollSpeed = 0.25;
scrollStop = false;
scrollStopY = 16;
scrollCentered = false;
chunkDisp = true;

for (var i = 0; i < scrollMax; i++)
    strScroll[i] = "";

xShift = 0;
yShift = 0;
textLingerTime = 120;
