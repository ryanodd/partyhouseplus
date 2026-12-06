function draw_text_ce(arg0, arg1, arg2, arg3)
{
    var str;
    
    if (arg3)
        str = string_even(arg2, arg3 - 1);
    else
        str = arg2;
    
    var numChars = string_length(str);
    var pixelWidth = numChars * 8;
    var startX = arg0 - floor(pixelWidth / 2);
    draw_text(startX, arg1, str);
}
