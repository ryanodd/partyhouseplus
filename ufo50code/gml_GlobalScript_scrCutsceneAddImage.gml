function scrCutsceneAddImage()
{
    var _cs = argument[0];
    var _slide = argument[1];
    var _sprite = argument[2];
    var _width = ds_map_find_value(_cs, "slide_width");
    var _height = ds_map_find_value(_cs, "slide_height");
    var _halign = ds_map_find_value(_cs, "slide_halign");
    var _valign = ds_map_find_value(_cs, "slide_valign");
    var _image_x = 4;
    
    switch (_halign)
    {
        case 0:
            _image_x = 4;
            break;
        
        case 2:
            _image_x = screenWidth - sprite_get_width(_sprite);
            break;
        
        case 1:
            _image_x = (screenWidth * 0.5) - (sprite_get_width(_sprite) * 0.5);
            break;
    }
    
    var _image_y = 4;
    
    switch (_valign)
    {
        case 0:
            _image_y = 4;
            break;
        
        case 2:
            _image_y = screenHeight - sprite_get_height(_sprite);
            break;
        
        case 1:
            _image_y = (screenHeight * 0.5) - (sprite_get_height(_sprite) * 0.5);
            break;
    }
    
    var _image = instance_create_depth(_image_x, _image_y, 0, oCutsceneImage);
    
    with (_image)
    {
        myScene = argument[1];
        image_speed = argument[3];
        image_loop = argument[4];
        
        if (argument_count >= 10)
        {
            posXFrom = argument[5];
            posYFrom = argument[6];
            posXTo = argument[7];
            posYTo = argument[8];
            myTimeTotal = argument[9];
        }
        
        if (argument_count >= 11)
            myDelay = argument[10];
        
        if (argument_count >= 12)
            myGridLock = argument[11];
        
        sprite_index = _sprite;
        depth = other.image_depth;
        trace("IMAGE ADDED", sprite_get_name(sprite_index), x, y, posXFrom, posYFrom, posXTo, posYTo);
    }
    
    image_depth--;
    return _image;
}
