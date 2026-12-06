function scrCutsceneAddText(arg0, arg1, arg2, arg3, arg4, arg5)
{
    var _cs = arg0;
    var _width = ds_map_find_value(_cs, "slide_width");
    var _height = ds_map_find_value(_cs, "slide_height");
    var _halign = ds_map_find_value(_cs, "slide_halign");
    var _valign = ds_map_find_value(_cs, "slide_valign");
    var _text_x = 0;
    
    switch (_halign)
    {
        case 0:
            _text_x = screenWidth - (screenWidth * _width);
            break;
        
        case 2:
            _text_x = 0;
            break;
        
        case 1:
            _text_x = (screenWidth * 0.5) - (screenWidth * _width * 0.5);
            break;
    }
    
    var _text_y = 0;
    
    switch (_valign)
    {
        case 0:
            _text_y = screenHeight - (screenHeight * _height);
            break;
        
        case 2:
            _text_y = 0;
            break;
    }
    
    var _textbox = instance_create_depth(0, 0, 0, oCutsceneText);
    
    with (_textbox)
    {
        myScene = arg1;
        myMessage = arg2;
        xOff = _text_x;
        yOff = _text_y;
        textWidth = other.screenWidth - 16 - ((other.screenWidth - 16) * _width);
        
        if (textWidth == 0)
            textWidth = 384;
        
        textHeight = (other.screenHeight - 16) * _height;
        str[0] = arg3;
        str[1] = arg4;
        str[2] = arg5;
    }
    
    return _textbox;
}
