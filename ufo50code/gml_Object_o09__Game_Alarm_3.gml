shakeY = -shakeY;

if (shakeCount > 0)
{
    shakeCount -= 1;
    alarm[3] = 2;
}
else
{
    shakeX = 0;
    shakeY = 0;
}
