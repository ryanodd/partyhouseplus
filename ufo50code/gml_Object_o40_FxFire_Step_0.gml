if (t < 3)
{
    t++;
}
else if (step < 5)
{
    image_index++;
    t = 0;
    step++;
}
else
{
    instance_destroy();
}
