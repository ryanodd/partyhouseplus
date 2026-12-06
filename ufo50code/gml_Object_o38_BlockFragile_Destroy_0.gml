if (armed && state == 1)
{
    var bul = instance_create(x + 3, y + 3, o38_Bullet01);
    bul.speed = 1/3;
    bul.direction = 0;
    bul = instance_create(x + 3, y - 3, o38_Bullet01);
    bul.speed = 1/3;
    bul.direction = 0;
    bul = instance_create(x + 3, y - 9, o38_Bullet01);
    bul.speed = 1/3;
    bul.direction = 0;
    bul = instance_create(x + 3, y - 9, o38_Bullet01);
    bul.speed = 1/3;
    bul.direction = 90;
    bul = instance_create(x - 3, y - 9, o38_Bullet01);
    bul.speed = 1/3;
    bul.direction = 90;
    bul = instance_create(x - 3, y - 9, o38_Bullet01);
    bul.speed = 1/3;
    bul.direction = 180;
    bul = instance_create(x - 3, y - 3, o38_Bullet01);
    bul.speed = 1/3;
    bul.direction = 180;
    bul = instance_create(x - 3, y + 3, o38_Bullet01);
    bul.speed = 1/3;
    bul.direction = 180;
}
