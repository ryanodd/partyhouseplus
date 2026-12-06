with (o45__Game)
    scrSfx(soundLifeRefill, 70);

if (o45__Game.hp == o45__Game.hpMax)
    scr45_GainScore(0, 100, other.x, other.y);
else
    o45__Game.hp = min(o45__Game.hpMax, o45__Game.hp + 4);

with (other)
    instance_destroy();
