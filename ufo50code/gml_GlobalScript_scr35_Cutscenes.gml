function scr35_Cutscenes(arg0)
{
    var _k = 0;
    var _str = ["", "", ""];
    
    switch (arg0)
    {
        case UnknownEnum.Value_2:
            scrBGM(bgm35_intro);
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 1, 0, 0, 5);
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_IntroLayers_1, 0, false, -48, 0, 48, 0, 80, 0, 8))
                image_index = 0;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_IntroLayers_1, 0, false, 96, 0, 0, 0, 80, 0, 8))
                image_index = 1;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_IntroLayers_1, 0, false, -118, 0, 32, 0, 80, 120, 16))
                image_index = 2;
            
            scrCutsceneAddImage(slide[_k], _k, s35_CutsceneBorder, 0, false, 0, -4, 0, -4, 0, 0, 8);
            _str = scrStringSplit("intro_1", 41, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, _str[0], _str[1], _str[2]))
            {
                delayCount = 120;
                autoClose = true;
            }
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 1, 0, 0, 5);
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_IntroLayers_1, 0, false, 0, 0, 0, 0, 80, 0, 8))
                image_index = 0;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_IntroLayers_1, 0, false, 0, 0, 0, 0, 80, 0, 8))
                image_index = 1;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_CutsceneFade, 0.4, false, 0, 0, 0, 0, 160, 160, 8))
                image_index = 0;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_IntroLayers_2, 0, false, 32, 0, 32, 0, 20, 20, 8))
                image_index = 0;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_IntroLayers_2, 0, false, 128, 0, 0, 0, 40, 30, 16))
                image_index = 1;
            
            scrCutsceneAddImage(slide[_k], _k, s35_CutsceneBorder, 0, false, 0, -4, 0, -4, 0, 0, 8);
            _str = scrStringSplit("intro_2", 41, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, _str[0], _str[1], _str[2]))
            {
                delayCount = 120;
                autoClose = true;
            }
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 1, 0, 0, 5);
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_IntroLayers_2, 0, false, 0, -32, 0, 0, 60, 0, 8))
                image_index = 2;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_IntroLayers_2, 0, false, 0, 32, 0, 0, 60, 0, 4))
                image_index = 3;
            
            scrCutsceneAddImage(slide[_k], _k, s35_CutsceneBorder, 0, false, 0, -4, 0, -4, 0, 0, 8);
            _str = scrStringSplit("intro_3", 41, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, _str[0], _str[1], _str[2]))
            {
                delayCount = 120;
                autoClose = true;
            }
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 1, 0, 0, 5);
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_CutsceneBorder, 0, false, 0, 0, 0, 0, 0, 0, 8))
                image_index = 5;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_IntroLayers_2, 0, false, 0, 0, 0, 0, 60, 0, 8))
                image_index = 8;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_IntroLayers_2, 0, false, 0, 0, 0, 0, 60, 0, 8))
                image_index = 4;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_IntroLayers_2, 0, false, -48, 0, 0, 0, 20, 30, 8))
                image_index = 5;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_IntroLayers_2, 0, false, 72, 0, 0, 0, 20, 30, 8))
                image_index = 7;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_IntroLayers_2, 0, false, 0, 0, 0, 0, 20, 30, 8))
            {
                image_index = 6;
                flickerIn = 40;
            }
            
            scrCutsceneAddImage(slide[_k], _k, s35_CutsceneBorder, 0, false, 0, -4, 0, -4, 0, 0, 8);
            _str = scrStringSplit("intro_4", 41, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, _str[0], _str[1], _str[2]))
            {
                delayCount = 120;
                autoClose = true;
            }
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 1, 0, 0, 5);
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_IntroLayers_2, 0, false, 0, -96, 0, -4, 80, 0, 4))
                image_index = 9;
            
            scrCutsceneAddImage(slide[_k], _k, s35_CutsceneBorder, 0, false, 0, -4, 0, -4, 0, 0, 8);
            _str = scrStringSplit("intro_5", 41, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, _str[0], _str[1], _str[2]))
            {
                delayCount = 120;
                autoClose = true;
            }
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 1, 0, 0, 5);
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_IntroLayers_2, 0, false, 0, 0, 0, 0, 0, 0, 8))
                image_index = 10;
            
            scrCutsceneAddImage(slide[_k], _k, s35_CutsceneBorder, 0, false, 0, -4, 0, -4, 0, 0, 8);
            _str = array_create(3);
            _str[0] = string("{0}{1}", scrString("intro_6"), global.CARRIAGE_RETURN);
            _str[1] = string("{0}{1}", scrString("intro_6"), global.CARRIAGE_RETURN);
            _str[2] = string("{0}!", scrString("intro_6"));
            
            with (scrCutsceneAddText(slide[_k], _k, 0, _str[0], _str[1], _str[2]))
            {
                delayCount = 120;
                autoClose = true;
            }
            
            ds_map_destroy(slide[_k]);
            _k++;
            nextRoom = rm35_DunSlash;
            break;
        
        case UnknownEnum.Value_3:
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 1, 0, 0, 5);
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroLayers, 0, false, 0, -96, 0, 0, 1, 80, 8))
                image_index = 0;
            
            scrCutsceneAddImage(slide[_k], _k, s35_CutsceneBorder, 0, false, 0, 0, 0, 0, 0, 0, 8);
            _str = scrStringSplit("outro_1", 41, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, _str[0], _str[1], _str[2]))
            {
                delayCount = 120;
                autoClose = true;
            }
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 1, 0, 0, 5);
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroLayers, 0, false, 0, 0, 0, 0, 1, 0, 8))
                image_index = 0;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroShine, 0.1, false, 0, -96, 0, 4, 1, 0, 8))
                image_index = 0;
            
            scrCutsceneAddImage(slide[_k], _k, s35_CutsceneBorder, 0, false, 0, 0, 0, 0, 0, 0, 8);
            _str = scrStringSplit("outro_2", 41, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, _str[0], _str[1], _str[2]))
            {
                delayCount = 120;
                autoClose = true;
            }
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 1, 0, 0, 5);
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroLayers, 0, false, 0, 0, 0, 0, 1, 0, 8))
                image_index = 0;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroShine, 0, false, 0, 4, 0, 4, 1, 0, 8))
                image_index = 5;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroLayers, 0, false, 0, 15, 0, 0, 30, 0, 1))
            {
                image_index = 4;
                flickerIn = 30;
                appearDelay = 30;
            }
            
            scrCutsceneAddImage(slide[_k], _k, s35_CutsceneBorder, 0, false, 0, 0, 0, 0, 0, 0, 8);
            _str = scrStringSplit("outro_3", 41, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, _str[0], _str[1], _str[2]))
            {
                delayCount = 120;
                autoClose = true;
            }
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 1, 0, 0, 5);
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroLayers, 0, false, 0, 0, 0, 0, 0, 0, 8))
                image_index = 5;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroLayers, 0, false, 0, 0, 0, 0, 0, 0, 8))
                image_index = 6;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroLayers, 0, false, 0, 96, 0, 0, 60, 30, 8))
                image_index = 8;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_CutsceneBorder, 0, false, 0, 96, 0, 0, 0, 0, 8))
                image_index = 6;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_CutsceneFade, 0.1, false, 0, 0, 0, 0, 160, 160, 8))
            {
                image_index = image_number - 1;
                reversed = true;
            }
            
            scrCutsceneAddImage(slide[_k], _k, s35_CutsceneBorder, 0, false, 0, 0, 0, 0, 0, 0, 8);
            _str = scrStringSplit("outro_4", 41, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, _str[0], _str[1], _str[2]))
            {
                delayCount = 120;
                autoClose = true;
            }
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 1, 0, 0, 5);
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroLayers, 0, false, 0, 0, 0, 0, 0, 0, 8))
                image_index = 5;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroLayers, 0, false, 0, 0, 0, 0, 0, 0, 8))
                image_index = 6;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroField, 0.4, false, 0, 0, 0, 0, 160, 160, 8))
                image_index = 0;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroLayers, 0, false, 0, 0, 0, 0, 0, 0, 8))
                image_index = 9;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroLayers, 0, false, 96, 0, 0, 0, 60, 30, 8))
                image_index = 11;
            
            scrCutsceneAddImage(slide[_k], _k, s35_CutsceneBorder, 0, false, 0, 0, 0, 0, 0, 0, 8);
            _str = scrStringSplit("outro_5", 41, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, _str[0], _str[1], _str[2]))
            {
                delayCount = 120;
                autoClose = true;
            }
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 0, 0, 0, 0);
            var _credits = scrCutsceneAddCredits(slide[_k], _k, 0);
            
            with (_credits)
            {
                style = 3;
                fontType = 1;
                fontHeight = 16;
                scrollLines = 60;
                scrollMax = scrollLines;
                textLingerTime = 180;
                
                for (var n = 0; n < scrollLines; n++)
                {
                    strScroll[n] = scrStringManual("game_credits_35_" + string(n + 1), 0);
                    strScroll[n] = string_even(strScroll[n], 3);
                }
            }
            
            ds_map_destroy(slide[_k]);
            nextRoom = rmTitleScreens;
            break;
        
        case UnknownEnum.Value_4:
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 1, 0, 0, 5);
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroLayers, 0, false, 0, -96, 0, 0, 1, 80, 8))
                image_index = 2;
            
            scrCutsceneAddImage(slide[_k], _k, s35_CutsceneBorder, 0, false, 0, 0, 0, 0, 0, 0, 8);
            _str = scrStringSplit("outro_1_TRUE", 41, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, _str[0], _str[1], _str[2]))
            {
                delayCount = 120;
                autoClose = true;
            }
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 1, 0, 0, 5);
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroLayers, 0, false, 0, 0, 0, 0, 1, 0, 8))
                image_index = 2;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroShine, 0.1, false, 0, -96, 0, 4, 1, 0, 8))
                image_index = 0;
            
            scrCutsceneAddImage(slide[_k], _k, s35_CutsceneBorder, 0, false, 0, 0, 0, 0, 0, 0, 8);
            _str = scrStringSplit("outro_2", 41, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, _str[0], _str[1], _str[2]))
            {
                delayCount = 120;
                autoClose = true;
            }
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 1, 0, 0, 5);
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroLayers, 0, false, 0, 0, 0, 0, 1, 0, 8))
                image_index = 0;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroShine, 0, false, 0, 4, 0, 4, 1, 0, 8))
                image_index = 5;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroLayers, 0, false, 0, 15, 0, 0, 30, 0, 1))
            {
                image_index = 4;
                flickerIn = 30;
                appearDelay = 30;
            }
            
            scrCutsceneAddImage(slide[_k], _k, s35_CutsceneBorder, 0, false, 0, 0, 0, 0, 0, 0, 8);
            _str = scrStringSplit("outro_3", 41, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, _str[0], _str[1], _str[2]))
            {
                delayCount = 120;
                autoClose = true;
            }
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 1, 0, 0, 5);
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroLayers, 0, false, 0, 0, 0, 0, 0, 0, 8))
                image_index = 5;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroLayers, 0, false, 0, 0, 0, 0, 0, 0, 8))
                image_index = 7;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroLayers, 0, false, 0, 96, 0, 0, 60, 30, 8))
                image_index = 8;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_CutsceneBorder, 0, false, 0, 96, 0, 0, 0, 0, 8))
                image_index = 6;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_CutsceneFade, 0.1, false, 0, 0, 0, 0, 160, 160, 8))
            {
                image_index = image_number - 1;
                reversed = true;
            }
            
            scrCutsceneAddImage(slide[_k], _k, s35_CutsceneBorder, 0, false, 0, 0, 0, 0, 0, 0, 8);
            _str = scrStringSplit("outro_4_TRUE", 41, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, _str[0], _str[1], _str[2]))
            {
                delayCount = 120;
                autoClose = true;
            }
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 1, 0, 0, 5);
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroLayers, 0, false, 0, 0, 0, 0, 0, 0, 8))
                image_index = 5;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroLayers, 0, false, 0, 0, 0, 0, 0, 0, 8))
                image_index = 7;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_CutsceneFade, 0.4, false, 0, 0, 0, 0, 160, 160, 8))
                image_index = 0;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroLayers, 0, false, 0, 0, 0, 0, 0, 0, 8))
                image_index = 13;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroLayers, 0, false, -160, 0, 0, 0, 160, 0, 16))
                image_index = 12;
            
            scrCutsceneAddImage(slide[_k], _k, s35_CutsceneBorder, 0, false, 0, 0, 0, 0, 0, 0, 8);
            _str = scrStringSplit("outro_5_TRUE", 41, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, _str[0], _str[1], _str[2]))
            {
                delayCount = 120;
                autoClose = true;
            }
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 1, 0, 0, 5);
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroLayers, 0, true, 0, 24, 0, 0, 120, 0, 1))
                image_index = 14;
            
            with (scrCutsceneAddImage(slide[_k], _k, s35_OutroLayers, 0, true, 0, -64, 0, 0, 120, 0, 1))
                image_index = 15;
            
            scrCutsceneAddImage(slide[_k], _k, s35_CutsceneBorder, 0, false, 0, 0, 0, 0, 0, 0, 8);
            _str = scrStringSplit("outro_6_TRUE", 41, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, _str[0], _str[1], _str[2]))
            {
                delayCount = 120;
                autoClose = true;
            }
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 0, 0, 0, 0);
            var _credits = scrCutsceneAddCredits(slide[_k], _k, 0);
            
            with (_credits)
            {
                style = 3;
                fontType = 1;
                fontHeight = 16;
                scrollLines = 60;
                scrollMax = scrollLines;
                textLingerTime = 180;
                
                for (var n = 0; n < scrollLines; n++)
                {
                    strScroll[n] = scrStringManual("game_credits_35_" + string(n + 1), 0);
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
    Value_2 = 2,
    Value_3,
    Value_4
}
