var xv = camera_get_view_x(view_get_camera(0));
var yv = camera_get_view_y(view_get_camera(0));

if (bgmCurr != 0)
{
    if ((xv == 768 && yv == 1120) || (xv == 768 && yv == 672) || (xv == 1152 && yv == 672))
    {
        bgmCurr = 0;
        scrBGM(bgm16_hub);
    }
}

if (bgmCurr != 1)
{
    if ((xv == 768 && yv == 224) || (xv == 1152 && yv == 448) || (xv == 1152 && yv == 0))
    {
        bgmCurr = 1;
        scrBGM(bgm16_tower);
    }
}

if (bgmCurr != 2)
{
    if (xv == 384 && yv == 224)
    {
        bgmCurr = 2;
        scrBGM(bgm16_rest);
    }
}

if (bgmCurr != 3)
{
    if ((xv == 384 && yv == 1120) || (xv == 1536 && yv == 1344))
    {
        bgmCurr = 3;
        scrBGM(bgm16_bellows);
    }
}

if (bgmCurr != 9)
{
    if ((xv == 1536 && yv == 0 && global.g16_bossClear == UnknownEnum.Value_0) || (xv == 1152 && yv == 1344))
    {
        bgmCurr = 9;
        muteBGM();
    }
}

enum UnknownEnum
{
    Value_0
}
