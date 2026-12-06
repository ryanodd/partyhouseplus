if (!verify(o21_Game))
    exit;

x += (3 * o21_Game.windDirection);
y += 3;
timer++;

if (timer > 20)
    instance_destroy();
