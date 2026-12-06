var _numAntBlack = instance_number(o25_AntBlack);
var _numAntRed = instance_number(o25_AntRed);
var _numAntBlackQueen = instance_number(o25_AntBlackQueen);
var _numAntRedQueen = instance_number(o25_AntRedQueen);
var _closeIn = false;

if (_numAntBlack == 1 && _numAntBlackQueen == 0)
    _closeIn = true;

if (_numAntRed == 1 && _numAntRedQueen == 0)
    _closeIn = true;

if (!active && _closeIn)
{
    active = true;
    alarm[1] = moveSpeed;
}
