image_index = 1;

if (triggered && !instance_exists(oTextBox))
{
    if (bufferedSound != -1)
    {
        scrSfx(bufferedSound, 50);
        bufferedSound = -1;
    }
    
    scr51_ReconcileThings();
    
    with (o51_Game)
        waiting = false;
    
    triggered = false;
}
