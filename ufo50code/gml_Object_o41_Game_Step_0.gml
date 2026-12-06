scrGetInput(0);

if (futureState != state)
{
    prevState = state;
    state = futureState;
    subState = 0;
    stateTimer = 0;
}

event_user(state);

if (screenShake)
{
    set_view(screenX + scrIRandomRange(-screenShakeAmount, screenShakeAmount), screenY + scrIRandomRange(-screenShakeAmount, screenShakeAmount));
    screenShake--;
    
    if (screenShake == 0)
        set_view(screenX, screenY);
}
else
{
    screenX = camera_get_view_x(view_get_camera(0));
    screenY = camera_get_view_y(view_get_camera(0));
}

timer++;
