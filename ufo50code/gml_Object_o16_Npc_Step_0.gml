var tank = collision_line(x - 8, y + 8, x + 24, y + 8, oPlayer, 0, 1);

if (state == 0)
{
    if (instance_exists(tank))
    {
        if ((tank.x % 16) == 0)
        {
            with (o16_Mas)
                scrSfx(soundText, 30, true);
            
            line = 0;
            char[0] = 0;
            char[1] = 0;
            char[2] = 0;
            textPart[0] = "";
            textPart[1] = "";
            textPart[2] = "";
            state = 1;
        }
    }
}
else if (state == 1)
{
    if (!textDone)
    {
        if (char[line] < string_length(text[num][line]))
        {
            char[line]++;
            textPart[line] = string_copy(text[num][line], 1, char[line]);
        }
        else if (line < 2)
        {
            line++;
        }
        else
        {
            with (o16_Mas)
                mute(soundText);
            
            textDone = true;
        }
    }
    
    var _leave = true;
    
    if (instance_exists(tank))
    {
        if ((tank.x % 16) == 0)
            _leave = false;
    }
    
    if (_leave)
    {
        with (o16_Mas)
            mute(soundText);
        
        textDone = false;
        state = 0;
    }
}
