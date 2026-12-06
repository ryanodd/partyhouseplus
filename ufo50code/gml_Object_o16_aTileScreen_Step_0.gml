if (t++ >= 3)
{
    t = 0;
    var iprev = image_index;
    
    while (image_index == iprev)
        image_index = scrChoose(0, 1, 2);
}
