if (substate == 0)
{
    substate = 1;
    cutsStr = -99;
    cutsTrans = false;
    var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
    
    with (obj)
    {
        image = s04_CutIntro;
        imageEnd = 6;
        imageLen[0] = 1;
        imageLen[1] = 1;
        imageLen[2] = 1;
        imageLen[3] = 1;
        imageLen[4] = 1;
        var getStr = scrStringSplit("intro_1", 42, 3);
        str1[0] = getStr[0];
        str2[0] = getStr[1];
        str3[0] = getStr[2];
        getStr = scrStringSplit("intro_2", 42, 3);
        str1[1] = getStr[0];
        str2[1] = getStr[1];
        str3[1] = getStr[2];
        getStr = scrStringSplit("intro_3", 42, 3);
        str1[2] = getStr[0];
        str2[2] = getStr[1];
        str3[2] = getStr[2];
        getStr = scrStringSplit("intro_4", 42, 3);
        str1[3] = getStr[0];
        str2[3] = getStr[1];
        str3[3] = getStr[2];
        getStr = scrStringSplit("intro_5", 42, 3);
        str1[4] = getStr[0];
        str2[4] = getStr[1];
        str3[4] = getStr[2];
        getStr = scrStringSplit("intro_6", 42, 3);
        str1[5] = getStr[0];
        str2[5] = getStr[1];
        str3[5] = getStr[2];
    }
}

if (substate == 1)
{
    if (instance_exists(oTextBox))
    {
        if (cutsStr != oTextBox.strCount)
        {
            cutsStr = oTextBox.strCount;
            scrSfx(soundCutsText, 10);
        }
    }
    
    if (instance_exists(oDCut))
    {
        if (!cutsTrans && oDCut.currImage == 5 && oDCut.state == 1)
        {
            cutsTrans = true;
            scrSfx(soundCutsTransform, 30);
        }
    }
    
    if (!ver(oDCut))
    {
        scrResetSpeedRun();
        scr04_ChangeState(STATE_MAP_SCREEN);
    }
}
