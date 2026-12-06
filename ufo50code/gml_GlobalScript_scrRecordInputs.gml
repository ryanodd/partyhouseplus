function scrRecordInputs()
{
    if (global.INPUT_RECORD)
    {
        if (pressUp != oldPressUp)
        {
            var index = array_length(global.inputPlayback);
            global.inputPlayback[index][0] = global.inputFrame;
            global.inputPlayback[index][1] = 0;
            global.inputPlayback[index][2] = 0;
            global.inputPlayback[index][3] = pressUp;
        }
        
        if (holdUp != oldHoldUp)
        {
            var index = array_length(global.inputPlayback);
            global.inputPlayback[index][0] = global.inputFrame;
            global.inputPlayback[index][1] = 0;
            global.inputPlayback[index][2] = 1;
            global.inputPlayback[index][3] = holdUp;
        }
        
        if (pressDown != oldPressDown)
        {
            var index = array_length(global.inputPlayback);
            global.inputPlayback[index][0] = global.inputFrame;
            global.inputPlayback[index][1] = 1;
            global.inputPlayback[index][2] = 0;
            global.inputPlayback[index][3] = pressDown;
        }
        
        if (holdDown != oldHoldDown)
        {
            var index = array_length(global.inputPlayback);
            global.inputPlayback[index][0] = global.inputFrame;
            global.inputPlayback[index][1] = 1;
            global.inputPlayback[index][2] = 1;
            global.inputPlayback[index][3] = holdDown;
        }
        
        if (pressLeft != oldPressLeft)
        {
            var index = array_length(global.inputPlayback);
            global.inputPlayback[index][0] = global.inputFrame;
            global.inputPlayback[index][1] = 2;
            global.inputPlayback[index][2] = 0;
            global.inputPlayback[index][3] = pressLeft;
        }
        
        if (holdLeft != oldHoldLeft)
        {
            var index = array_length(global.inputPlayback);
            global.inputPlayback[index][0] = global.inputFrame;
            global.inputPlayback[index][1] = 2;
            global.inputPlayback[index][2] = 1;
            global.inputPlayback[index][3] = holdLeft;
        }
        
        if (pressRight != oldPressRight)
        {
            var index = array_length(global.inputPlayback);
            global.inputPlayback[index][0] = global.inputFrame;
            global.inputPlayback[index][1] = 3;
            global.inputPlayback[index][2] = 0;
            global.inputPlayback[index][3] = pressRight;
        }
        
        if (holdRight != oldHoldRight)
        {
            var index = array_length(global.inputPlayback);
            global.inputPlayback[index][0] = global.inputFrame;
            global.inputPlayback[index][1] = 3;
            global.inputPlayback[index][2] = 1;
            global.inputPlayback[index][3] = holdRight;
        }
        
        if (fire1pressed != oldFire1pressed)
        {
            var index = array_length(global.inputPlayback);
            global.inputPlayback[index][0] = global.inputFrame;
            global.inputPlayback[index][1] = 4;
            global.inputPlayback[index][2] = 0;
            global.inputPlayback[index][3] = fire1pressed;
        }
        
        if (fire1 != oldFire1)
        {
            var index = array_length(global.inputPlayback);
            global.inputPlayback[index][0] = global.inputFrame;
            global.inputPlayback[index][1] = 4;
            global.inputPlayback[index][2] = 1;
            global.inputPlayback[index][3] = fire1;
        }
        
        if (fire1released != oldFire1released)
        {
            var index = array_length(global.inputPlayback);
            global.inputPlayback[index][0] = global.inputFrame;
            global.inputPlayback[index][1] = 4;
            global.inputPlayback[index][2] = 2;
            global.inputPlayback[index][3] = fire1released;
        }
        
        if (fire2pressed != oldFire2pressed)
        {
            var index = array_length(global.inputPlayback);
            global.inputPlayback[index][0] = global.inputFrame;
            global.inputPlayback[index][1] = 5;
            global.inputPlayback[index][2] = 0;
            global.inputPlayback[index][3] = fire2pressed;
        }
        
        if (fire2 != oldFire2)
        {
            var index = array_length(global.inputPlayback);
            global.inputPlayback[index][0] = global.inputFrame;
            global.inputPlayback[index][1] = 5;
            global.inputPlayback[index][2] = 1;
            global.inputPlayback[index][3] = fire2;
        }
        
        if (fire2released != oldFire2released)
        {
            var index = array_length(global.inputPlayback);
            global.inputPlayback[index][0] = global.inputFrame;
            global.inputPlayback[index][1] = 5;
            global.inputPlayback[index][2] = 2;
            global.inputPlayback[index][3] = fire2released;
        }
        
        if (pressStart)
        {
            var index = array_length(global.inputPlayback);
            global.inputPlayback[index][0] = global.inputFrame;
            global.inputPlayback[index][1] = 6;
            global.inputPlayback[index][2] = 0;
            global.inputPlayback[index][3] = pressStart;
            var _id = global.currGameID;
            
            if (_id < 10)
                _id = "0" + string(_id);
            else
                _id = string(_id);
            
            var _file = file_text_open_write(working_directory + _id + "_AttractMode.txt");
            
            for (var i = 0; i < array_length(global.inputPlayback); i++)
            {
                var _str = "            ";
                _str += ("global.inputPlayback[" + string(i) + ",0]=" + string(global.inputPlayback[i][0]) + ";   ");
                _str += ("global.inputPlayback[" + string(i) + ",1]=" + string(global.inputPlayback[i][1]) + ";   ");
                _str += ("global.inputPlayback[" + string(i) + ",2]=" + string(global.inputPlayback[i][2]) + ";   ");
                _str += ("global.inputPlayback[" + string(i) + ",3]=" + string(global.inputPlayback[i][3]) + ";   ");
                file_text_write_string(_file, _str);
                file_text_writeln(_file);
            }
            
            file_text_close(_file);
            global.inputPlayback = array_create(0);
            global.inputFrame = 0;
        }
        
        global.inputFrame++;
    }
}
