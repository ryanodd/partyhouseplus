if (futureState != state)
{
    prevState = state;
    state = futureState;
    subState = 0;
    stateTimer = 0;
}

if (controller != 3)
{
    if (state == STATE_LEVEL_GEN)
        scrGetInputMerged();
    else if (state == STATE_COMBAT)
        scrGetInputBoth();
    else if (hotseat)
        scrGetInput(0);
    else
        scrGetInput(controller - 1);
}
else if (state == STATE_LEVEL_GEN)
{
    scrGetInputMerged();
}
else
{
    event_user(7);
}

event_user(state);
timer++;

if (timer > 400)
    timer -= 400;

if ((timer % 20) == 0)
    flicker20 = !flicker20;

if ((timer % 8) == 0)
    flicker8 = !flicker8;

for (var p = 1; p <= 2; p++)
{
    for (var i = 0; i < NUM_RESOURCES; i++)
    {
        if (controller == 3)
            resourceDelta[p][i] = 0;
        
        if (resourceDelta[p][i] != 0)
        {
            if (resourceDelta[p][i] > 0 && (timer % 4) == 0)
            {
                scr50_Sfx(soundResourceAdd, 25);
                resourceDelta[p][i] = approach(resourceDelta[p][i], 0, 1);
                
                if ((resources[p][i] - resourceDelta[p][i]) >= RES_MAX[i])
                    resourceDelta[p][i] = 0;
                
                break;
            }
            else if (resourceDelta[p][i] < 0 && (timer % 6) == 0)
            {
                resourceDelta[p][i] = approach(resourceDelta[p][i], 0, 1);
                break;
            }
        }
    }
}
