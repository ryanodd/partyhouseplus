if (!operational)
    exit;

if (state == 10)
{
    if (t-- <= 0)
    {
        t = 0;
        image_index = 1;
        state = 1;
    }
}

if (state == 1)
{
    var tankTest = false;
    
    for (var i = 0; i < 4; i++)
    {
        if (place_meeting(x + lengthdir_x(1, i * 90), y + lengthdir_y(1, i * 90), oPlayer))
        {
            tankTest = true;
            break;
        }
    }
    
    if (!tankTest)
        state++;
}
else if (state == 2)
{
    if (t-- <= 0)
    {
        t = 0;
        image_index = 0;
        state = 0;
    }
}
