var _stage = global.g16_lvCurr;
var _x2, _y2, _x1, _y1;

if (_stage == 18)
{
    _x1 = 0;
    _y1 = 224;
    _x2 = 2304;
    _y2 = 448;
}
else if (_stage == 27)
{
    _x1 = 1152;
    _y1 = 0;
    _x2 = 1536;
    _y2 = 1792;
}
else if (_stage == 30)
{
    _x1 = 0;
    _y1 = 1120;
    _x2 = 3072;
    _y2 = 2016;
}
else if (lvSize[_stage] == 1)
{
    _x1 = scrQuantize(lvStartX[_stage], 384, 1);
    _y1 = scrQuantize(lvStartY[_stage], 224, 1);
    _x2 = _x1 + 384;
    _y2 = _y1 + 224;
}
else if (room == rm16_WarptankV)
{
    if (lvScroll[_stage] == 1)
    {
        _y1 = scrQuantize(lvStartY[_stage], 224, 1);
        _y2 = _y1 + (lvSize[_stage] * 224);
    }
    else
    {
        _y2 = scrQuantize(lvStartY[_stage], 224, 2);
        _y1 = _y2 - (lvSize[_stage] * 224);
    }
    
    _x1 = scrQuantize(lvStartX[_stage], 384, 1);
    _x2 = _x1 + 384;
}
else
{
    if (lvScroll[_stage] == 1)
    {
        _x1 = scrQuantize(lvStartX[_stage], 384, 1);
        _x2 = _x1 + (lvSize[_stage] * 384);
    }
    else
    {
        _x2 = scrQuantize(lvStartX[_stage], 384, 2);
        _x1 = _x2 - (lvSize[_stage] * 384);
    }
    
    _y1 = scrQuantize(lvStartY[_stage], 224, 1);
    _y2 = _y1 + 224;
}

_x2--;
_y2--;

with (o16_CapsulePad)
{
    if (point_in_rectangle(x, y, _x1, _y1, _x2, _y2))
        visible = true;
}

with (o16_Checkpoint)
{
    if (point_in_rectangle(x, y, _x1, _y1, _x2, _y2))
        visible = true;
}

with (o16_AppearBlock)
{
    if (point_in_rectangle(x, y, _x1, _y1, _x2, _y2))
        visible = true;
}

with (o16_Rotato)
{
    if (point_in_rectangle(x, y, _x1, _y1, _x2, _y2))
        operational = true;
}

with (o16_ParasiteBlock)
{
    if (point_in_rectangle(x, y, _x1, _y1, _x2, _y2))
        operational = true;
}

with (o16_PushBlock)
{
    if (point_in_rectangle(x, y, _x1, _y1, _x2, _y2))
    {
        operational = true;
        visible = true;
    }
}

with (o16_ChainBlock)
{
    if (point_in_rectangle(x, y, _x1, _y1, _x2, _y2))
    {
        operational = true;
        visible = true;
    }
}

with (o16_Magnet)
{
    if (point_in_rectangle(x, y, _x1, _y1, _x2, _y2))
    {
        operational = true;
        visible = true;
    }
}

with (o16_FireBlock)
{
    if (point_in_rectangle(x, y, _x1, _y1, _x2, _y2))
    {
        operational = true;
        visible = true;
    }
}

with (o16_ShockBlock)
{
    if (point_in_rectangle(x, y, _x1, _y1, _x2, _y2))
    {
        operational = true;
        visible = true;
    }
}

with (o16_Mplat)
{
    if (point_in_rectangle(x, y, _x1, _y1, _x2, _y2))
    {
        operational = true;
        visible = true;
    }
}

with (o16_TrailoMove)
{
    if (point_in_rectangle(x, y, _x1, _y1, _x2, _y2))
        operational = true;
}
