if (life > 0)
{
    life -= 1;
    
    if (life == 60)
        alarm[0] = 1;
}
else
{
    instance_destroy();
}
