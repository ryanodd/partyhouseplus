scrFlicker(id, 16777215, 12, 6, round(x), round(y), 1, 1, 0);

if (goldTimer)
{
    isFlickering = true;
    goldTimer -= 0.5;
}
else
{
    scrFlickerInit(id);
}
