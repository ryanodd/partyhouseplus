if (talkToggle == 0)
    talkToggle = 1;
else
    talkToggle = 0;

if (instance_exists(textBox))
{
    if (textBox.currStr < 4)
        alarm[0] = rand(5, 20);
}
