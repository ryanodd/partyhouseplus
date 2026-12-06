if (state == -1)
{
    if (!global.g19_doorOpen[num])
    {
        if (spawn != -1)
            gate = instance_create(xx, yy, spawn);
        
        state = 0;
    }
    else
    {
        image_index = 1;
        state = 10;
    }
}
else if (state == 1)
{
    if (instance_exists(o19_Mas))
    {
        if (o19_Mas.swimState == 0)
        {
            scrSfx(o19_Mas.soundSwitch, 50);
            
            if (spawn != -1 && instance_exists(gate))
            {
                with (gate)
                    instance_destroy();
            }
            
            global.g19_doorOpen[num] = true;
            image_index = 1;
            state = 10;
        }
    }
}
