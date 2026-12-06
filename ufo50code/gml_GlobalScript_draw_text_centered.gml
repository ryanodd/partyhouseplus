function draw_text_centered(arg0, arg1, arg2, arg3)
{
    var numChars = string_length(arg2);
    var pixelWidth = numChars * arg3;
    var startX = arg0 - floor(pixelWidth / 2);
    draw_text(startX, arg1, arg2);
}
