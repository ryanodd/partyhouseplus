if (t++ >= 10)
{
    t = 0;
    var _ufo = collision_rectangle(x - 8, y - 8, x + 24, y, o38_UfoParked, 0, 0);
    
    if (!verify(_ufo))
        exit;
    
    var _block = instance_place(x, y - 8, o38_BlockFragile);
    
    if (verify(_block))
        exit;
    
    if (_ufo.x < (x + 8))
        _ufo.x++;
    else if (_ufo.x > (x + 8))
        _ufo.x--;
}
