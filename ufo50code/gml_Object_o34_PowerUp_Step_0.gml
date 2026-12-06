if (state == 0)
{
    if (t++ >= 30)
    {
        t = 0;
        canCollect = true;
        state++;
    }
    
    exit;
}

if (t++ >= 300)
    instance_destroy();
