if (other.id == lassoTarget)
{
    if (!miss)
    {
        with (other)
            shakeCount = 10;
    }
    
    instance_destroy();
}
