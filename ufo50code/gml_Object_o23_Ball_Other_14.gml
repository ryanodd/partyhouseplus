var _xFree = xCollision;
var _yFree = yCollision;
var _xPrev = -1;
var _yPrev = -1;
var _n = 0;
var _nAdd = 0.05;
var _safety = 0;

while (place_meeting(_xFree, _yFree, o23_BD1) || place_meeting(_xFree, _yFree, o23_BD2))
{
    _yFree--;
    
    if (_safety++ >= 100)
        break;
}

_safety = 0;

while (place_meeting(_xFree, _yFree, o23_BD3) || place_meeting(_xFree, _yFree, o23_BD4))
{
    _yFree++;
    
    if (_safety++ >= 100)
        break;
}

_safety = 0;

while (place_meeting(_xFree, _yFree, oBlockPar))
{
    if (xsp == 0)
        break;
    
    while (_xFree == _xPrev)
    {
        _n += _nAdd;
        _xFree = xCollision - (xsp * _n);
        
        if (xsp < 0)
            _xFree = ceil(_xFree);
        else
            _xFree = floor(_xFree);
    }
    
    _xPrev = _xFree;
    
    if (_safety++ >= 8)
    {
        _xFree = x;
        break;
    }
}

xToWall = _xFree;
yToWall = _yFree;
