scrFontDefault();

if (state == STATE_BLACKSCREEN)
    scrFillScreen(0);

if (state == STATE_TITLE)
{
    if (substate == SUB_BUFFER)
    {
        scrFillScreen(0);
        exit;
    }
    
    var titleImage = -1;
    var xShift = 0;
    var yShift = 0;
    
    switch (global.currGameID)
    {
        case 1:
            titleImage = bgTitle_Mortol2;
            break;
        
        case 2:
            titleImage = bgTitle_Attactics;
            break;
        
        case 3:
            titleImage = bgTitle_Campanella;
            break;
        
        case 4:
            titleImage = bgTitle_Camouflage;
            break;
        
        case 5:
            titleImage = bgTitle_Devilition;
            break;
        
        case 6:
            titleImage = bgTitle_Golfaria;
            break;
        
        case 7:
            titleImage = bgTitle_Vainger;
            break;
        
        case 8:
            titleImage = bgTitle_Campanella3;
            break;
        
        case 9:
            titleImage = bgTitle_FistHell;
            break;
        
        case 10:
            titleImage = bgTitle_Porgy;
            break;
        
        case 11:
            titleImage = bgTitle_Mooncat;
            break;
        
        case 12:
            titleImage = bgTitle_Grimstone;
            break;
        
        case 13:
            titleImage = bgTitle_RailHeist;
            break;
        
        case 14:
            titleImage = bgTitle_QuibbleRace;
            break;
        
        case 15:
            titleImage = bgTitle_Velgress;
            break;
        
        case 16:
            titleImage = bgTitle_WarpTank;
            break;
        
        case 17:
            titleImage = bgTitle_VertShmup;
            xShift = 112;
            yShift = 32;
            break;
        
        case 18:
            titleImage = bgTitle_BlockKoala;
            break;
        
        case 19:
            titleImage = bgTitle_Divers;
            break;
        
        case 21:
            titleImage = bgTitle_Waldorf;
            break;
        
        case 22:
            titleImage = bgTitle_BushidoBall;
            break;
        
        case 23:
            titleImage = bgTitle_Pingolf;
            break;
        
        case 24:
            titleImage = bgTitle_Rakshasa;
            break;
        
        case 25:
            titleImage = bgTitle_Combatants;
            break;
        
        case 26:
            titleImage = bgTitle_KickClub;
            break;
        
        case 27:
            titleImage = bgTitle_MagicGarden;
            break;
        
        case 28:
            titleImage = bgTitle_BigBellRace;
            break;
        
        case 29:
            titleImage = bgTitle_Mortol;
            break;
        
        case 30:
            titleImage = bgTitle_Overbold;
            break;
        
        case 31:
            titleImage = bgTitle_Elfazar;
            break;
        
        case 32:
            titleImage = bgTitle_Onion;
            break;
        
        case 33:
            titleImage = bgTitle_Diskonia;
            break;
        
        case 34:
            titleImage = bgTitle_Ninpek;
            break;
        
        case 35:
            titleImage = bgTitle_Vambrace;
            xShift = 48;
            break;
        
        case 36:
            titleImage = bgTitle_PartyHouse;
            break;
        
        case 37:
            titleImage = bgTitle_PilotQuest;
            break;
        
        case 38:
            titleImage = bgTitle_Campanella2;
            break;
        
        case 39:
            titleImage = bgTitle_NightManor;
            break;
        
        case 41:
            titleImage = bgTitle_MiniMax;
            break;
        
        case 42:
            titleImage = bgTitle_Hyper;
            break;
        
        case 43:
            titleImage = bgTitle_HotFoot;
            break;
        
        case 44:
            titleImage = bgTitle_RockOn;
            break;
        
        case 45:
            titleImage = bgTitle_CyberOwls;
            break;
        
        case 46:
            titleImage = bgTitle_Photoshoot;
            break;
        
        case 47:
            titleImage = bgTitle_SeasideDrive;
            xShift = 32;
            yShift = 32;
            break;
        
        case 48:
            titleImage = bgTitle_Zoldath;
            break;
        
        case 49:
            titleImage = bgTitle_PaintChase;
            break;
        
        case 50:
            titleImage = bgTitle_Avianos;
            break;
    }
    
    if (titleImage != -1)
    {
        draw_sprite(titleImage, 0, xShift + titleX, yShift + titleY);
    }
    else
    {
        scrSetFont(global.fontTall);
        
        if (introStyle == 1)
            draw_set_color(global.palette[11]);
        
        scrDrawTextCentered(string_even(global.mGameTitle[global.currGame], 3), titleX, 64 + titleY, 8, 384);
        scrFontDefault();
    }
    
    var _showCopyright = true;
    
    if (introStyle == 1)
        _showCopyright = false;
    
    if (substate == SUB_SLIDERIGHT)
        _showCopyright = false;
    
    if (_showCopyright)
    {
        var _year = global.mGameYear[global.currGame];
        var _yearRounded = floor(_year);
        
        if (_year <= 1986.1)
        {
            draw_text_ce(192, 200 + titleY, "@ " + string(_yearRounded) + " " + scrStringManual("copyright_unlimited_solutions", 0), 2);
        }
        else if (_yearRounded == 1986)
        {
            draw_text_ce(192, 200 + titleY, "@ " + string(_yearRounded) + "         ", 2);
            draw_sprite(sUFOSoftTitle, 0, 184, 200 + titleY);
        }
        else
        {
            draw_text_ce(192, 200 + titleY, "@ " + string(_yearRounded) + " " + scrStringManual("copyright_ufo_soft", 0), 2);
        }
    }
    
    if (introStyle == 1)
    {
        draw_text_ce(192 + titleX, 104 + titleY, scrStringManual("title_credits_1", 0), 4);
        draw_text_ce(192 + titleX, 112 + titleY, scrStringManual("title_credits_2", 0), 4);
    }
    
    if ((substate == SUB_DROPDOWN || substate == SUB_SLIDERIGHT || substate == SUB_TITLE || substate == SUB_CONFIRM) && inputPause == 0)
    {
        if (menuSelBot == 0)
        {
            scrDrawTextInput(192 - titleX, 152 + titleY, menuOption[0], 0, 0, 3);
        }
        else
        {
            var _lineSpacing;
            
            if (menuSelBot == 1)
                _lineSpacing = 16;
            else
                _lineSpacing = 8;
            
            for (var i = 0; i <= menuSelBot; i++)
            {
                if (menuAvail[i])
                    draw_set_color(c_white);
                else
                    draw_set_color(global.palette[16]);
                
                scrDrawTextInput(160 - titleX, 152 + (_lineSpacing * i) + titleY, menuOption[i], 0, 0, 0);
                
                if (menuToggle[i] == 0)
                {
                    draw_text((160 + menuToggleX) - titleX, 152 + (_lineSpacing * i) + titleY, "A");
                    draw_text_color((176 + menuToggleX) - titleX, 152 + (_lineSpacing * i) + titleY, "B", global.palette[16], global.palette[16], global.palette[16], global.palette[16], 1);
                }
                else if (menuToggle[i] == 1)
                {
                    draw_text_color((160 + menuToggleX) - titleX, 152 + (_lineSpacing * i) + titleY, "A", global.palette[16], global.palette[16], global.palette[16], global.palette[16], 1);
                    draw_text((176 + menuToggleX) - titleX, 152 + (_lineSpacing * i) + titleY, "B");
                }
            }
            
            if (substate != SUB_CONFIRM && substate != SUB_DROPDOWN && substate != SUB_SLIDERIGHT)
            {
                if (introStyle != 1)
                {
                    draw_sprite(pointerSprite, 0, 128 - titleX, 149 + (menuSel * _lineSpacing) + titleY);
                }
                else
                {
                    stateCounter++;
                    
                    if ((round(stateCounter / 8) % 2) == 0)
                        draw_sprite(sLittleArrow, 0, 151 - titleX, 152 + (menuSel * _lineSpacing) + titleY);
                }
            }
        }
    }
    
    if (substate == SUB_SELECTED && (stateCounter % 3) != 0)
    {
        if (menuSelBot == 0)
        {
            scrDrawTextInput(192, 152, menuOption[0], 0, 0, 3);
        }
        else
        {
            var _lineSpacing;
            
            if (menuSelBot == 1)
                _lineSpacing = 16;
            else
                _lineSpacing = 8;
            
            for (var i = 0; i <= menuSelBot; i++)
            {
                if (i == menuSel)
                    scrDrawTextInput(160, 152 + (_lineSpacing * i), menuOption[i], 0, 0, 0);
            }
            
            draw_sprite(pointerSprite, 0, 128, 149 + (menuSel * _lineSpacing));
        }
    }
}

if (global.currGameID == 11 && state == STATE_TITLE)
{
    for (var i = 0; i < 3; i++)
    {
        if (collectionEgg[i])
            draw_sprite(s11_Egg, i, 280 + (32 * i), 176);
    }
}
