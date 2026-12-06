timer++;

if (image_index == 0)
{
    var r = rand(1, 24);
    
    if (r == 1)
    {
        timer = 0;
        image_index = 1;
    }
}
else
{
    var r = rand(1, 8);
    
    if (r == 1 && timer >= 6)
    {
        timer = 0;
        image_index = 0;
    }
}
