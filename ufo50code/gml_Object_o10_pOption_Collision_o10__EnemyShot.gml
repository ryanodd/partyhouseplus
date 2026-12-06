if (optionType == 1 && moveCount == 0)
{
    moveCount = 120;
    followLerp = 0.1;
    instance_destroy(other.id);
}
