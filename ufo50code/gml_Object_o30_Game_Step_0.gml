if (futureState != state)
{
    prevState = state;
    state = futureState;
    subState = 0;
    stateTimer = 0;
}

scrGetInput(controller - 1);
event_user(state);
timer++;

if (holdFlicker)
{
    holdFlicker--;
    timer = 0;
    flicker16 = true;
    flicker8 = true;
}

if ((timer % 16) == 0)
    flicker16 = !flicker16;

if ((timer % 8) == 0)
    flicker8 = !flicker8;

if (moneyDelta != 0 && (timer % 1) == 0)
    moneyDelta = approach(moneyDelta, 0, 5);

if (prizeDelta != 0 && (timer % 1) == 0)
    prizeDelta = approach(prizeDelta, 0, 5);

set_view(0, 0);

if (screenShake)
{
    screenShake--;
    set_view(scrIRandomRange(-2, 2), scrIRandomRange(-2, 2));
}

palIndex += 0.2;

if (palIndex >= 16)
    palIndex = 0;
