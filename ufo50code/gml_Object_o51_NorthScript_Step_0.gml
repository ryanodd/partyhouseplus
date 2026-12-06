if (saveState[1] == 1 && !destroyTimer && !instance_exists(oTextBox))
{
    saveState[1] = 2;
    scr51_ReconcileThings();
    destroyTimer = 120;
    
    with (o51_Game)
        scrSfx(soundDisappear, 50);
}
else if (saveState[1] == 2 && !destroyTimer)
{
    instance_destroy();
}
