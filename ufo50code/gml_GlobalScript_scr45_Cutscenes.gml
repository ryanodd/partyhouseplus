function scr45_Cutscenes(arg0)
{
    var _k = 0;
    var _str = ["", "", ""];
    
    switch (arg0)
    {
        case UnknownEnum.Value_5:
            scrLoadGame();
            nextRoom = rm45_CyberOwls;
            skipfull = true;
            musicPersists = true;
            
            if (!global.playIntro)
            {
                event_user(2);
                break;
            }
            
            if (inRecordOrPlayback())
            {
                room_goto(rm45_CyberOwls);
                break;
            }
            
            scrBGM(bgm45_intro, false);
            exitToTitleScreen = true;
            topLeftX = 4;
            topLeftY = 4;
            slide[_k] = scrCutsceneAddSlide(0.5, 1, 0, 0, 0, 5);
            endBehavior[_k] = 5;
            scrCutsceneAddImage(slide[_k], _k, cut45_intro_warehouse_1, 0.2, false);
            
            with (scrCutsceneAddImage(slide[_k], _k, cut45_intro_missile, 0, true, 0, -32, 0, 2, 120, 40, 2))
            {
                appearDelay = 60;
                flickerIn = 30;
            }
            
            with (scrCutsceneAddImage(slide[_k], _k, cut45_intro_crane, 0, true, 0, -32, 0, 2, 120, 40, 2))
            {
                appearDelay = 60;
                flickerIn = 30;
            }
            
            _str = scrStringSplit("intro_1", 18, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, _str[0], _str[1], _str[2]))
                autoClose = true;
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(0.5, 1, 0, 0, 0, 5);
            endBehavior[_k] = 5;
            
            with (scrCutsceneAddImage(slide[_k], _k, cut45_intro_warehouse_1, 0, false))
                image_index = image_number - 1;
            
            scrCutsceneAddImage(slide[_k], _k, cut45_intro_missile, 0, true, 0, 2, 0, 2, 30, 0);
            scrCutsceneAddImage(slide[_k], _k, cut45_intro_crane, 0, true, 0, 2, 0, 2, 30, 0);
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 0, 0, 0, 5);
            endBehavior[_k] = 5;
            
            with (scrCutsceneAddImage(slide[_k], _k, cut45_intro_warehouse_1, 0, false))
                image_index = image_number - 1;
            
            scrCutsceneAddImage(slide[_k], _k, cut45_intro_missile, 0, true, 0, 2, 0, 2, 0, 0);
            scrCutsceneAddImage(slide[_k], _k, cut45_intro_crane, 0, true, 0, 2, 0, 2, 0, 0);
            scrCutsceneAddImage(slide[_k], _k, cut45_intro_warehouse_2, 0.2, false, 192, 0, 192, 0, 0);
            
            with (scrCutsceneAddImage(slide[_k], _k, cut45_intro_mann, 0, true, 192, 0, 256, 64, 120, 120))
            {
                flickerIn = 30;
                flickerOut = 30;
            }
            
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 0, 0, 0, 5);
            endBehavior[_k] = 5;
            
            with (scrCutsceneAddImage(slide[_k], _k, cut45_intro_warehouse_1, 0.2, false))
            {
                image_index = image_number - 1;
                reversed = true;
            }
            
            scrCutsceneAddImage(slide[_k], _k, cut45_intro_missile, 0, true, 0, 2, 0, 2, 0, 0);
            scrCutsceneAddImage(slide[_k], _k, cut45_intro_crane, 0, true, 0, 2, 0, 2, 0, 0);
            
            with (scrCutsceneAddImage(slide[_k], _k, cut45_intro_warehouse_2, 0.2, false, 192, 0, 192, 0, 0))
                reversed = true;
            
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 0, 0, 0, 5);
            endBehavior[_k] = 5;
            scrCutsceneAddImage(slide[_k], _k, cut45_intro_ovaloffice, 0.2, false);
            _str = scrStringSplit("intro_2", 40, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, _str[0], _str[1], _str[2]))
                autoClose = true;
            
            _str = scrStringSplit("intro_3", 40, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 1, _str[0], _str[1], _str[2]))
                autoClose = true;
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 0, 0, 0, 5);
            endBehavior[_k] = 5;
            
            with (scrCutsceneAddImage(slide[_k], _k, cut45_intro_ovaloffice, 0.2, false))
                reversed = true;
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 1, 1, 0, 5);
            endBehavior[_k] = 5;
            scrCutsceneAddImage(slide[_k], _k, cut45_intro_desk, 0, true);
            
            with (scrCutsceneAddImage(slide[_k], _k, cut45_intro_phone, 0, true, 0, 0, -64, 0, 60, 60))
                flickerOut = 20;
            
            scrCutsceneAddImage(slide[_k], _k, cut45_intro_hand, 0, true, 0, 0, -32, 0, 60, 40);
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 1, 1, 0, 5);
            endBehavior[_k] = 5;
            scrCutsceneAddImage(slide[_k], _k, cut45_intro_desk, 0, true);
            scrCutsceneAddImage(slide[_k], _k, cut45_intro_hand, 0, true, -32, 0, -96, 16, 20, 60);
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 1, 1, 0, 5);
            endBehavior[_k] = 5;
            scrCutsceneAddImage(slide[_k], _k, cut45_intro_desk, 0.2, false);
            
            with (scrCutsceneAddImage(slide[_k], _k, cut45_intro_hand, 0, true, -96, 16, -96, 16, 20, 0))
                flickerOut = 20;
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 2, 0, 0, 0);
            endBehavior[_k] = 5;
            _str = scrStringSplit("intro_4", 40, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, _str[0], _str[1], _str[2]))
                autoClose = true;
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 0, 0, 0, 0);
            endBehavior[_k] = 5;
            
            with (scrCutsceneAddImage(slide[_k], _k, cut45_intro_hux, 0.2, false, 384, 216, 0, 0, 50, 30))
                flickerOut = 0;
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 0, 0, 0, 0);
            endBehavior[_k] = 5;
            
            with (scrCutsceneAddImage(slide[_k], _k, cut45_intro_hux, 0.2, false, 0, 0, 0, 0, 20, 0))
                flickerOut = 5;
            
            with (scrCutsceneAddImage(slide[_k], _k, cut45_intro_octavio, 0.2, false, -400, 0, 0, 0, 30, 0, 4))
                flickerOut = 0;
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 0, 0, 0, 0);
            endBehavior[_k] = 5;
            
            with (scrCutsceneAddImage(slide[_k], _k, cut45_intro_octavio, 0.2, false, 0, 0, 0, 0, 20, 0))
                flickerOut = 5;
            
            with (scrCutsceneAddImage(slide[_k], _k, cut45_intro_engle, 0.2, false, 384, 0, 0, 0, 30, 0, 4))
                flickerOut = 0;
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 0, 0, 0, 0);
            endBehavior[_k] = 5;
            
            with (scrCutsceneAddImage(slide[_k], _k, cut45_intro_engle, 0.2, false, 0, 0, 0, 0, 20, 0))
                flickerOut = 5;
            
            with (scrCutsceneAddImage(slide[_k], _k, cut45_intro_guin, 0.2, false, 0, 216, 0, 32, 30, 0, 4))
                flickerOut = 0;
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 0, 0, 0, 0);
            endBehavior[_k] = 5;
            
            with (scrCutsceneAddImage(slide[_k], _k, cut45_intro_guin, 0.2, false, 0, 32, 0, 0, 50, 0, 4))
                flickerOut = 15;
            
            ds_map_destroy(slide[_k]);
            _k++;
            break;
        
        case UnknownEnum.Value_6:
            topLeftX = 4;
            topLeftY = 4;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 0, 0, 0, 5);
            scrCutsceneAddImage(slide[_k], _k, cut45_arctic, 0.2, false);
            _str = scrStringSplit("cutscene_halfway", 40, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, _str[0], _str[1], _str[2]))
            {
                autoClose = true;
                soundText = o45__Game.soundTextGeneric;
            }
            
            ds_map_destroy(slide[_k]);
            _k++;
            nextRoom = rm45_CyberOwls2;
            break;
        
        case UnknownEnum.Value_7:
            topLeftX = 4;
            topLeftY = 4;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 0, 0, 0, 5);
            scrCutsceneAddImage(slide[_k], _k, cut45_gameover1, 0.2, false);
            _str = scrStringSplit("gameover_1", 40, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, _str[0], _str[1], _str[2]))
                autoClose = true;
            
            _str = scrStringSplit("gameover_2", 40, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 1, _str[0], _str[1], _str[2]))
                autoClose = true;
            
            ds_map_destroy(slide[_k]);
            _k++;
            exitToTitleScreen = true;
            break;
        
        case UnknownEnum.Value_8:
            for (var i = 0; i < 5; i++)
                score_45[i] = 0;
            
            scrLoadGame();
            topLeftX = 4;
            topLeftY = 4;
            instance_create(0, 0, o45__VictoryScreenTally);
            trace("FINAL SCENE!", score_45);
            slide[_k] = scrCutsceneAddSlide(0.5, 1, 0, 0, 0, 5);
            scrCutsceneAddImage(slide[_k], _k, cut45_end1, 0.2, false);
            _str = scrStringSplit("cutscene_win_1", 20, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, _str[0], _str[1], _str[2]))
                autoClose = true;
            
            _str = scrStringSplit("cutscene_win_2", 20, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 1, _str[0], _str[1], _str[2]))
                autoClose = true;
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 0, 0, 0, 0);
            scrCutsceneAddImage(slide[_k], _k, cut45_end2, 0.2, false, -4, -4, -4, -4, 0, 0, 0);
            _str = scrStringSplit("cutscene_win_3", 40, 3);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, _str[0], _str[1], _str[2]))
                autoClose = true;
            
            ds_map_destroy(slide[_k]);
            _k++;
            slide[_k] = scrCutsceneAddSlide(1, 0.5, 0, 0, 0, 0);
            scrCutsceneAddImage(slide[_k], _k, cut45_end2, 0.2, false, -4, -4, -4, -4, 0, 0, 0);
            
            with (scrCutsceneAddText(slide[_k], _k, 0, "", "", ""))
                autoClose = false;
            
            ds_map_destroy(slide[_k]);
            _k++;
            nextRoom = rm45_CyberOwlsCredits;
            break;
    }
}

enum UnknownEnum
{
    Value_5 = 5,
    Value_6,
    Value_7,
    Value_8
}
