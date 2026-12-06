if (timer)
{
    timer--;
    image_index = floor(timer / 8) % 2;
    
    if (timer == 0)
        image_index = 1;
}
