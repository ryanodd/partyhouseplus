timer++;

if ((timer % 8) == 0)
    scrFX(s21_Star, 0.2, scrIRandomRange(bbox_left, bboxRight()), scrIRandomRange(bbox_top, bboxBottom()));

if (timer >= 128)
{
    instance_create(x, y, o21_Fish);
    instance_destroy();
}
