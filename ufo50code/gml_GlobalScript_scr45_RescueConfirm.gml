function scr45_RescueConfirm()
{
    if (substate == 1500)
    {
        if (!instance_exists(oTextBox))
        {
            with (o45_mapWells)
                visible = true;
            
            var _capturedname = "";
            var _pn = "m";
            
            switch (sel)
            {
                case 0:
                    _capturedname = scrString("owlname_1");
                    break;
                
                case 1:
                    _capturedname = scrString("owlname_2");
                    _pn = "f";
                    break;
                
                case 2:
                    _capturedname = scrString("owlname_3");
                    _pn = "f";
                    break;
                
                case 3:
                    _capturedname = scrString("owlname_4");
                    break;
            }
            
            scrDrawTextBoxStringFormat(0, 148, 372, 68, -1000, "rescue_brief_1_" + string(_pn), _capturedname);
            text.drawBorder = false;
            substate += 1;
        }
    }
    else if (substate == 1501)
    {
        if (!instance_exists(oTextBox))
        {
            var _pn = "m";
            
            if (sel == 1 || sel == 2)
                _pn = "f";
            
            scrDrawTextBoxString(0, 148, 372, 68, -1000, "rescue_brief_2_" + string(_pn));
            text.drawBorder = false;
            substate += 1;
        }
    }
    else if (substate == 1502)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxString(0, 148, 372, 68, -1000, "rescue_confirm");
            
            with (oTextBox)
                drawBorder = false;
            
            charFree[0] = !o45__Game.missionStatus.octavio.captured;
            charFree[1] = !o45__Game.missionStatus.engle.captured;
            charFree[2] = !o45__Game.missionStatus.guin.captured;
            charFree[3] = !o45__Game.missionStatus.huxley.captured;
            charFree[4] = true;
            charSelected = 0;
            
            for (var a = 0; a < 5; a++)
            {
                if (charFree[a])
                {
                    charSelected = a;
                    break;
                }
            }
            
            yesNoWaiting = true;
            substate += 1;
        }
    }
    else if (substate == 1503)
    {
        scrGetInput(0);
        var _prevCharSelected = charSelected;
        
        if (pressUp)
        {
            var a = charSelected - 1;
            
            while (a >= 0)
            {
                if (charFree[a])
                {
                    charSelected = a;
                    break;
                }
                
                a--;
            }
        }
        
        if (pressDown)
        {
            var a = charSelected + 1;
            
            while (a < 5)
            {
                if (charFree[a])
                {
                    charSelected = a;
                    break;
                }
                
                a++;
            }
        }
        
        if (charSelected != _prevCharSelected)
        {
            with (o45__Game)
                scrSfx(soundMapYesNo, 10);
        }
        
        if (!instance_exists(oTextBox))
        {
            if (charSelected == 4)
            {
                substate = GAMESUBST_MAP_NAV;
                
                with (o45_mapWells)
                    visible = false;
            }
            else
            {
                with (o45__Game)
                    scrSfx(soundMapConfirm, 20);
                
                substate = 1504;
            }
        }
    }
}
