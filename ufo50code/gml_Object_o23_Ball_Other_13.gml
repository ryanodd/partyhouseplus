var _xFree = xCollision;
var _yFree = yCollision;
var _xPrev = -1;
var _yPrev = -1;
var _n = 0;
var _nAdd = 0.05;
var _safety = 0;

while (place_meeting(_xFree, _yFree, oBlockPar))
{
    if (xsp == 0 && ysp == 0)
        break;
    
    while (_xFree == _xPrev && _yFree == _yPrev)
    {
        _n += _nAdd;
        _xFree = xCollision - (xsp * _n);
        _yFree = yCollision - (ysp * _n);
        
        if (xsp < 0)
            _xFree = ceil(_xFree);
        else
            _xFree = floor(_xFree);
        
        if (ysp < 0)
            _yFree = ceil(_yFree);
        else
            _yFree = floor(_yFree);
    }
    
    _xPrev = _xFree;
    _yPrev = _yFree;
    
    if (_safety++ >= 8)
    {
        _xFree = x;
        _yFree = y;
        break;
    }
}

xToWall = _xFree;
yToWall = _yFree;
