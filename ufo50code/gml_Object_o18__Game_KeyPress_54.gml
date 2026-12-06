exit;

with (o18_BlockStar)
{
    muteBGM();
    scrSfx(sfx_polySpecial00, 85);
    o18__Game.prevState = o18__Game.state;
    o18__Game.state = 100;
    instance_create(x + 8, y + 8, o18_Star);
    instance_destroy();
}
