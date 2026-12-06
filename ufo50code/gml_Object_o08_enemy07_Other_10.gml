event_inherited();

if (life > 0)
    exit;

for (var i = 0; i < 2; i++)
{
    with (tail[i])
        instance_destroy();
}
