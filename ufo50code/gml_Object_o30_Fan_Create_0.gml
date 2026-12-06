var duplicate;

do
{
    var r = scrIRandomRange(1, 11);
    
    if (r == 1)
        sprite_index = s30_Fan1;
    
    if (r == 2)
        sprite_index = s30_Fan2;
    
    if (r == 3)
        sprite_index = s30_Fan3;
    
    if (r == 4)
        sprite_index = s30_Fan4;
    
    if (r == 5)
        sprite_index = s30_Fan5;
    
    if (r == 6)
        sprite_index = s30_Fan6;
    
    if (r == 7)
        sprite_index = s30_Fan7;
    
    if (r == 8)
        sprite_index = s30_Fan8;
    
    if (r == 9)
        sprite_index = s30_Fan9;
    
    if (r == 10)
        sprite_index = s30_Fan10;
    
    if (r == 11)
        sprite_index = s30_Fan11;
    
    duplicate = false;
    
    with (o30_Fan)
    {
        if (id != other.id && sprite_index == s30_Fan6 && other.sprite_index == s30_Fan6)
            duplicate = true;
    }
}
until (!duplicate);

image_speed = scrChoose(0.04, 0.05, 0.06, 0.07, 0.08, 0.09, 0.1, 0.11, 0.12);
depth = 1200;
