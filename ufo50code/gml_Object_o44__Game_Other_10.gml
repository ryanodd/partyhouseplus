if (keyboard_check_pressed(ord("0")))
    debugDispOn = !debugDispOn;

if (keyboard_check_pressed(ord("1")))
{
    if (state < 0)
    {
        with (o44_MapNode)
            winState = 1;
        
        for (var i = 1; i < numLevels; i++)
        {
            if (level[i] == 1)
                level[i] = 2;
            else
                level[i] = 1;
        }
    }
    else
    {
        hp = 999;
        meat = 999;
    }
}

if (keyboard_check_pressed(ord("2")))
{
    if (state == 0)
    {
        if (wave < numWaves)
        {
            wave++;
            
            with (o44_Jungle)
            {
                if (active)
                    scr44_SetWave(num);
            }
        }
    }
    else if (state == 1)
    {
        with (o44__Enemy)
            instance_destroy();
        
        with (o44_Jungle)
        {
            group = numGroups;
            alarm[0] = -1;
            waveDone = true;
        }
    }
}

if (keyboard_check_pressed(ord("9")))
    godModeOn = !godModeOn;
