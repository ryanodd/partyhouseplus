DOT_COUNT_MAX = 10;
dotCount = 0;
drawLaunch = false;
launch_mode = 0;
sprite_index = s06_Shadow;
dots = array_create(DOT_COUNT_MAX);

for (var i = 0; i < DOT_COUNT_MAX; i++)
{
    dots[i] = 
    {
        x: 0,
        y: 0,
        z: 0,
        height: 0,
        sprite: 0,
        frame: 0
    };
}
