function scrSelectCart(arg0)
{
    var _cart = -4;
    
    with (oIcon)
    {
        if (iconID == arg0)
        {
            selected = true;
            _cart = id;
        }
        else
        {
            selected = false;
        }
    }
    
    return _cart;
}
