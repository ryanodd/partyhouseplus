obj = instance_create(other.x, other.y, o26_fxPoints);

if (other.val == 1)
    obj.val = 200;
else if (other.val == 2)
    obj.val = 500;
else if (other.val == 3)
    obj.val = 1000;

myScore += obj.val;

if (livesProgress < 5 && myScore >= scoreThresh[livesProgress])
{
    event_user(4);
}
else
{
    with (o26__Game)
        scrSfx(soundItemCollect, 60);
}

with (other)
    instance_destroy();
