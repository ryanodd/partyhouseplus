if (soundText != -1)
    mute(soundText);

var _followup = false;

if (array_length(str) > 3)
{
    with (scrDrawTextBoxEx(xoff, yoff, width, height, depth, str[3], str[4], str[5]))
    {
        for (var i = 3; i < array_length(other.str); i++)
            str[i - 3] = other.str[i];
        
        boxDiff = 168;
        skipFrame = true;
    }
    
    _followup = true;
}

if (_followup && drawBorder)
{
    var obj = instance_create_depth(x, y, 0, oTextBoxAfter);
    obj.width = width;
    obj.height = height;
}

if (!_followup && instance_number(oTextBox) == 1)
    global.textboxExists = false;
