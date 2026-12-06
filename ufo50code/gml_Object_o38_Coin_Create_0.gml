depth = -10;
state = 0;
t = 0;
flash = 0;
xsp = scrChoose(-1, -0.6, -0.2, 0.2, 0.6, 1);
ysp = scrChoose(-1.5, -1.2, -0.8, -0.5);
dly = 30;
firstBounce = true;
var _size = 0;
var _sprite = s38_Coin;

with (o38_Mas)
{
    if (gameMode == MODE_CAVE)
    {
        _size = 1;
        _sprite = s38_CoinBig;
    }
}

size = _size;
sprite_index = _sprite;
image_speed = 0.2;
