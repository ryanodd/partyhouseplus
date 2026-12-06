if (staticCount > 0)
{
    staticCount--;
    
    if (staticCount == 0)
    {
        with (o45__Game)
            mute(soundDialogueStatic);
    }
}
else
{
    char = charNext;
}

if (instance_exists(oTextBox))
{
    textBox = instance_nearest(x, y, oTextBox);
    
    if (textBox.currStr >= 4)
    {
        alarm[0] = -1;
        talkToggle = 0;
    }
}
else
{
    instance_destroy();
}
