if (!o45__Game.spotlightsOn)
{
    instance_destroy();
}
else if (instance_exists(oTextBox))
{
    alarm[0] = moveTime;
    exit;
}
