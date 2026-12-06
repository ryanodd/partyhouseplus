if (state == UnknownEnum.Value_0 && heightLevel == 0 && z == 0 && isMoving)
{
    if (ballSpeed > 2)
    {
        ballSpeed -= 0.2;
    }
    else if (ballSpeed >= 0.1)
    {
        ballSpeed -= 0.1;
    }
    else
    {
        ballSpeed = 0;
        state = UnknownEnum.Value_3;
        miscCount = 30;
    }
}

enum UnknownEnum
{
    Value_0,
    Value_3 = 3
}
