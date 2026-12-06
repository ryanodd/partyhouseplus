if (!verify(o48_Game))
{
    instance_destroy();
    exit;
}

if (dropTimer)
{
    if (o48_Game.state == o48_Game.STATE_MESSAGE)
    {
        visible = false;
    }
    else
    {
        visible = true;
        dropTimer--;
        isFlickering = true;
    }
}
else
{
    scrFlickerInit(id);
}
