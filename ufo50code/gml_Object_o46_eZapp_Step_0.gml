if (!scrOnScreenEx(0))
    exit;

if (state < 9)
{
    if (t-- == 0)
    {
        if (state == 0)
        {
            t = scrChoose(60, 90, 120);
            
            if (instance_number(o46_eRoger) < 10)
                instance_create(x + 8, y + 8, o46_eRoger);
        }
        else
        {
            t = scrChoose(90, 300, 450);
            
            if (instance_number(o46_eRoger) < 4)
                instance_create(x + 8, y + 8, o46_eRoger);
        }
    }
}
