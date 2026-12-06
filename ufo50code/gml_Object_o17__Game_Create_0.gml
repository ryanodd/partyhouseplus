depth = -100;
scrInputClear();
state = -3;
substate = 0;
pLives = 1;
t = 0;
tBlink = 0;
CHERRY_GOAL = 300000;
WAVE1_DARK = true;
WAVE2_DARK = true;
ALT_HUD = false;
instance_create(0, 0, o17_BG);
scrOpenCurrFile();
prevHiscore = scrReadReal("HS 0 SCORE", 300000);
prevLoscore = scrReadReal("HS 9 SCORE", 10000);
scrCloseCurrFile();
grayHighScore = 0;
yellowHighScore = 0;
redHighScore = 0;
var _xview = 384;
var _yview = 0;
set_xview(_xview);

if (inRecordOrPlayback())
{
}
else if (global.playIntro)
{
    var obj = instance_create(_xview, _yview, oDCut);
    
    with (obj)
    {
        image = s17_cutIntro;
        imageEnd = 1;
        imageLen[0] = 4;
        autoPlay = true;
        skippable = true;
        
        for (var i = 0; i < 4; i++)
        {
            var s = scrStringSplit("intro_" + string(i + 1), 42, 3);
            str1[i] = s[0];
            str2[i] = s[1];
            str3[i] = s[2];
        }
    }
}
else
{
    state = -2;
    substate = -1;
    
    if (global.g17_pType != -1)
        sel = global.g17_pType;
    else
        sel = 1;
    
    pCharSel[0] = instance_create(_xview + 64, _yview + 200, o17_pCharSel);
    pCharSel[1] = instance_create(_xview + 64 + 128, _yview + 200, o17_pCharSel);
    pCharSel[2] = instance_create(_xview + 64 + 256, _yview + 200, o17_pCharSel);
    pCharSel[0].sprite_index = s17_p2ship;
    pCharSel[2].sprite_index = s17_p3ship;
    pCharSelBG[0] = instance_create(_xview + 27, _yview + 153, o17_bgCharSel);
    pCharSelBG[1] = instance_create(_xview + 27 + 128, _yview + 153, o17_bgCharSel);
    pCharSelBG[2] = instance_create(_xview + 27 + 256, _yview + 153, o17_bgCharSel);
}

wave = 0;
subwave = 0;
nextSubWave = true;
buttonDelay = 0;
dispWaveX = -64;
myScore = 0;
multiplier = 1;
currExtend = 0;
time = 0;
bonus = 0;
egg[0] = 0;
egg[1] = 0;
egg[2] = 0;
eggCollect[0] = 0;
eggCollect[1] = 0;
eggCollect[2] = 0;
eggIndex = 0;
currEgg = 0;
eggCollectCount = 0;
miscCount = 0;
miscCount2 = 0;
cutCount = 0;
creditsY = 216;
yesNo = -1;
yesNoWaiting = false;

if (inRecordOrPlayback())
    scr17_AttractMode();

scrResetSpeedRun();
scrLoadGame();
bgmInit = false;
myBGM[1] = bgm17_stage01;
myBGM[2] = bgm17_stage02;
myBGM[3] = bgm17_stage03;
myBGM[4] = bgm17_stage04;
myBGM[5] = bgm17_stage05;
