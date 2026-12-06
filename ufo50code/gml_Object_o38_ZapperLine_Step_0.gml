if (!init)
{
    var test = 0;
    
    if (instance_place(x + 16, y, o38_ZapperLine) || instance_place(x + 16, y, o38_ZapperCore))
        test += 2;
    
    if (instance_place(x, y - 16, o38_ZapperLine) || instance_place(x, y - 16, o38_ZapperCore))
        test += 4;
    
    if (instance_place(x - 16, y, o38_ZapperLine) || instance_place(x - 16, y, o38_ZapperCore))
        test += 8;
    
    if (instance_place(x, y + 16, o38_ZapperLine) || instance_place(x, y + 16, o38_ZapperCore))
        test += 16;
    
    if (test == 20)
        image_index = 2;
    else if (test == 10)
        image_index = 1;
    else if (test == 18)
        image_index = 3;
    else if (test == 24)
        image_index = 4;
    else if (test == 6)
        image_index = 5;
    else
        image_index = 6;
    
    init = true;
}
