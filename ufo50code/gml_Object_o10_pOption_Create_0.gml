depth = 99;
optionType = 0;
shotCount = 0;
moveCount = 0;
circletime = 0;
circlenum = 0;
hp = 0;
followLerp = 1;
var _optioncount = 0;

with (o10_pOption)
{
    _optioncount++;
    circletime = 0;
    
    if (id < other.id)
        other.circlenum += 1;
}

with (o10_pOption)
    circletimeBase = (circlenum / _optioncount) * 360;

act = false;
