function scr06_Cutscenes(arg0)
{
    var _k = 0;
    var _str = ["", "", ""];
    
    switch (arg0)
    {
        case UnknownEnum.Value_0:
            if (inRecordOrPlayback())
            {
                global.g06_inCutscene = false;
                instance_destroy();
                exit;
            }
            
            _k = 0;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 1, 0, 0, 0);
            scrCutsceneAddImage(slide[_k], _k, s06_GolfIntro, 0, false);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, "", scrString("intro_1"), ""))
            {
                autoClose = true;
                soundText = sfx_text_loop01c;
            }
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 1, 0, 0, 0);
            
            with (scrCutsceneAddImage(slide[_k], _k, s06_GolfIntro, 0.2, false))
            {
                soundImage = sfx_text_loop01c;
                soundImage = sfx_camera00;
                soundImageFrame = 1;
            }
            
            with (scrCutsceneAddText(slide[_k], _k, 0, "", scrString("intro_2"), ""))
            {
                appearDelay = 60;
                autoClose = true;
                soundText = sfx_text_loop01c;
            }
            
            ds_map_destroy(slide[_k]);
            _k++;
            nextRoom = rm06_Golfania;
            break;
        
        case UnknownEnum.Value_1:
            _k = 0;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 0, 0, 0, 0);
            scrCutsceneAddImage(slide[_k], _k, s06_GolfOutro, 0, false);
            _str = scrStringSplit("outro_1", 41, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, _str[0], _str[1], _str[2]))
                alignCenter = true;
            
            with (scrCutsceneAddText(slide[_k], _k, 1, "", scrString("outro_2"), ""))
                alignCenter = true;
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 0, 0, 0, 0);
            var _credits = scrCutsceneAddCredits(slide[_k], _k, 0, false);
            
            with (_credits)
            {
                style = 3;
                fontType = 1;
                fontHeight = 16;
                scrollLines = 45;
                scrollMax = scrollLines;
                textLingerTimer = 180;
                
                for (var n = 0; n < scrollLines; n++)
                {
                    strScroll[n] = scrStringManual("game_credits_6_" + string(n + 1), 0);
                    strScroll[n] = string_even(strScroll[n], 3);
                }
            }
            
            ds_map_destroy(slide[_k]);
            nextRoom = rmTitleScreens;
            exitToTitleScreen = true;
            break;
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1
}
