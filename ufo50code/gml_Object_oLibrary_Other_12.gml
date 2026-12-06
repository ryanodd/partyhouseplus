SUB_INIT = 0;
SUB_PLAY = 1;

if (substate == SUB_INIT)
{
    parallaxCounter = 0;
    INTRO_DONE = false;
    INTRO_TIME = -60;
    INTRO_SCENE = 1;
    INTRO_PPOSX = -20;
    INTRO_PPOSY = 140;
    INTRO_IPOSX = 400;
    INTRO_IPOSY = 140;
    intro_px = INTRO_PPOSX;
    intro_py = INTRO_PPOSY;
    intro_ix = INTRO_IPOSX;
    intro_iy = INTRO_IPOSY;
    ROPE1_Y = 0;
    ROPE2_Y = 0;
    scrTransition(16, 30, 0, 0, true);
    scrSwitchSub(SUB_PLAY);
}
else if (substate == SUB_PLAY)
{
    parallaxCounter += PARALLAX_SPEED;
    
    switch (INTRO_SCENE)
    {
        case 1:
            var _d = 120;
            intro_px = lerp(INTRO_PPOSX, 162, INTRO_TIME / _d);
            intro_py = INTRO_PPOSY;
            
            if (INTRO_TIME == _d)
            {
                INTRO_TIME = 0;
                INTRO_SCENE++;
                INTRO_PPOSX = intro_px;
                INTRO_PPOSY = intro_py;
            }
            else
            {
                INTRO_TIME++;
                
                if (INTRO_TIME > 16 && (INTRO_TIME % 16) == 0)
                    scrSfxLibrary(soundIntroStep);
            }
            
            break;
        
        case 2:
            var _d = 60;
            
            if (INTRO_TIME == _d)
            {
                INTRO_TIME = 0;
                INTRO_SCENE++;
            }
            else
            {
                INTRO_TIME++;
            }
            
            break;
        
        case 3:
            var _d = 30;
            intro_px = lerp(INTRO_PPOSX, 208, INTRO_TIME / _d);
            intro_py = INTRO_PPOSY;
            
            if (INTRO_TIME == _d)
            {
                INTRO_TIME = 0;
                INTRO_SCENE++;
                INTRO_PPOSX = intro_px;
                INTRO_PPOSY = intro_py;
            }
            else
            {
                INTRO_TIME++;
                
                if ((INTRO_TIME % 16) == 0)
                    scrSfxLibrary(soundIntroStep);
            }
            
            break;
        
        case 4:
            var _d = 60;
            
            if (INTRO_TIME == _d)
            {
                INTRO_TIME = 0;
                INTRO_SCENE++;
                scrSfxLibrary(soundIntroJumpLow);
            }
            else
            {
                INTRO_TIME++;
            }
            
            break;
        
        case 5:
            var _d = 25;
            intro_px = lerp(INTRO_PPOSX, 176, min(INTRO_TIME, _d) / _d);
            intro_py = INTRO_PPOSY + lengthdir_y(16, 180 * (min(INTRO_TIME, _d) / _d));
            intro_ix = lerp(INTRO_IPOSX, 368, INTRO_TIME / _d);
            intro_iy = INTRO_IPOSY;
            
            if (INTRO_TIME == (_d + 10))
            {
                INTRO_TIME = 0;
                INTRO_SCENE++;
                INTRO_PPOSX = intro_px;
                INTRO_PPOSY = intro_py;
                INTRO_IPOSX = intro_ix;
                scrSfxLibrary(soundIntroJumpLow);
            }
            else
            {
                INTRO_TIME++;
            }
            
            break;
        
        case 6:
            var _d = 30;
            intro_px = lerp(INTRO_PPOSX, 224, min(INTRO_TIME, _d) / _d);
            intro_py = INTRO_PPOSY + lengthdir_y(24, 180 * (min(INTRO_TIME, _d) / _d));
            intro_ix = lerp(INTRO_IPOSX, 320, min(INTRO_TIME, _d) / _d);
            intro_iy = INTRO_IPOSY;
            
            if (INTRO_TIME == (_d + 10))
            {
                INTRO_TIME = 0;
                INTRO_SCENE++;
                INTRO_PPOSX = intro_px;
                INTRO_PPOSY = intro_py;
                INTRO_IPOSX = intro_ix;
                scrSfxLibrary(soundIntroJumpHi);
            }
            else
            {
                INTRO_TIME++;
            }
            
            break;
        
        case 7:
            var _d = 60;
            intro_px = lerp(INTRO_PPOSX, 160, min(INTRO_TIME, _d / 2) / _d);
            intro_py = INTRO_PPOSY + lengthdir_y(64, 180 * (min(INTRO_TIME, _d * 0.8) / _d));
            intro_ix = INTRO_IPOSX;
            intro_iy = INTRO_IPOSY;
            
            if (INTRO_TIME > (_d / 2))
            {
                ROPE1_Y = intro_py - 76;
                ROPE2_Y = -ROPE1_Y / 8;
            }
            
            if (INTRO_TIME == (_d / 2))
                scrSfxLibrary(soundIntroGrab);
            
            if (INTRO_TIME == (_d + 30))
            {
                INTRO_TIME = 0;
                INTRO_SCENE++;
                INTRO_PPOSX = intro_px;
                INTRO_PPOSY = intro_py;
                INTRO_IPOSX = intro_ix;
            }
            else
            {
                INTRO_TIME++;
            }
            
            break;
        
        case 8:
        case 9:
            var _d = 24;
            intro_px = INTRO_PPOSX;
            intro_py = INTRO_PPOSY + lengthdir_y((24 - min(INTRO_TIME, _d)) * ((7 - INTRO_SCENE) * 0.2), 360 * (INTRO_TIME / _d));
            ROPE1_Y = intro_py - 76;
            ROPE2_Y = (-ROPE1_Y / 2) + 8;
            intro_ix = INTRO_IPOSX;
            intro_iy = INTRO_IPOSY;
            
            if (INTRO_TIME == 0)
                scrSfxLibrary(soundIntroPull);
            
            if (INTRO_TIME >= (_d + 10))
            {
                INTRO_TIME = 0;
                INTRO_SCENE++;
                INTRO_PPOSX = intro_px;
                INTRO_PPOSY = intro_py;
                INTRO_IPOSX = intro_ix;
            }
            else
            {
                INTRO_TIME++;
            }
            
            break;
        
        case 10:
            var _d = 24;
            
            if (INTRO_TIME == 0)
                scrSfxLibrary(soundIntroSpinJump);
            
            intro_px = INTRO_PPOSX;
            INTRO_PPOSY = lerp(INTRO_PPOSY, 124, 0.2);
            intro_py = INTRO_PPOSY - (INTRO_TIME % 4);
            ROPE1_Y = intro_py - 76;
            ROPE2_Y = lerp(ROPE2_Y, -16, 0.2) + (INTRO_TIME % 4);
            intro_ix = lerp(INTRO_IPOSX, 334, min(INTRO_TIME, _d) / _d);
            intro_iy = lerp(INTRO_IPOSY, 100, min(INTRO_TIME, _d) / _d);
            
            if (INTRO_TIME >= (_d + 50))
            {
                INTRO_TIME = 0;
                INTRO_SCENE++;
                INTRO_PPOSX = intro_px;
                INTRO_PPOSY = intro_py;
                INTRO_IPOSX = intro_ix;
                INTRO_IPOSY = intro_iy;
                bgY = 0;
                ghopX = 32;
                ghopY = 808;
                ghopSpeedV = 0;
                introAnimTimerCountMax = 20;
                introAnimTimerCount = 0;
                introAnimTimerToggle = false;
                scrSfxLibrary(soundIntroKick);
            }
            else
            {
                INTRO_TIME++;
            }
            
            break;
        
        case 11:
            var _d = 72;
            var _v = 18;
            var _curtainOpenTime = 50;
            bgSpeed = 1;
            
            if (INTRO_TIME >= _curtainOpenTime)
                bgY += bgSpeed;
            
            if (bgY > 0)
            {
                with (oAudioHandler)
                {
                    if (introStingerState == 0)
                    {
                        bgmTitleStingerA = audio_play_sound(bgm00_stingTitleA, 100, false);
                        introStingerState = 1;
                    }
                }
            }
            
            ROPE1_Y += 9;
            ROPE2_Y -= 8;
            
            if (INTRO_TIME >= (_d + 50))
            {
                INTRO_TIME = 0;
                INTRO_SCENE = 21;
                INTRO_IPOSY = 140;
                ghopSpeedV = -4;
            }
            else
            {
                INTRO_TIME++;
            }
            
            break;
        
        case 21:
            bgSpeed = min(bgSpeed + 0.5, 12);
            bgY = floor(min(1944, bgY + bgSpeed));
            ghopX -= 4;
            ghopY += ghopSpeedV;
            
            if (ghopSpeedV < 8)
                ghopSpeedV += 0.05;
            
            if (introAnimTimerCount > 0)
            {
                introAnimTimerCount -= 1;
            }
            else
            {
                introAnimTimerToggle = !introAnimTimerToggle;
                introAnimTimerCount = introAnimTimerCountMax;
            }
            
            ROPE1_Y += 11;
            
            if (bgY == 1944)
            {
                INTRO_SCENE = 24;
                INTRO_PPOSY = 432;
                INTRO_IPOSY = 432;
                INTRO_PPOSX = 64;
                INTRO_IPOSX = 320;
                scrTitleStart();
            }
            
            break;
        
        case 24:
            if (screenShakeCount > 0)
                screenShakeCount--;
            
            var _d = 64;
            INTRO_TIME++;
            
            with (oAudioHandler)
            {
                if (introStingerState < 2)
                {
                    if (audio_is_playing(bgmTitleStingerA))
                        audio_sound_gain(bgmTitleStingerA, 0, 100);
                    
                    bgmTitleStingerB = audio_play_sound(bgm00_stingTitleB, 100, false);
                    introStingerState = 2;
                }
            }
            
            INTRO_PPOSY = lerp(INTRO_PPOSY, 216, 0.1);
            
            if (INTRO_TIME > 10)
                INTRO_IPOSY = lerp(INTRO_IPOSY, 216, 0.1);
            
            if (INTRO_TIME == _d)
            {
                INTRO_TIME = 0;
                INTRO_DONE = true;
            }
            
            break;
    }
    
    if ((fire2pressed || pressStart || keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_enter)) && (INTRO_TIME > 10 || INTRO_SCENE > 1))
    {
        if (INTRO_SCENE < 24)
        {
            INTRO_SCENE = 24;
            INTRO_TIME = 0;
            INTRO_PPOSY = 432;
            INTRO_IPOSY = 432;
            INTRO_PPOSX = 64;
            INTRO_IPOSX = 320;
            scrTitleStart();
        }
        else
        {
            scrSfxLibrary(soundTitleConfirm);
            screenShakeCount = 0;
            
            with (oTitleLeaves)
                instance_destroy();
            
            scrSwitchState(STATE_PROFILE);
            exit;
        }
    }
    
    if (INTRO_DONE)
        scrSwitchState(STATE_LOGO);
}
