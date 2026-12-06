if (t++ >= 30)
{
    t = scrChoose(0, 20, 24, 28);
    var yspawn, ykill;
    
    if (dir == -1)
    {
        yspawn = (y + ysiz) - 8;
        ykill = y;
    }
    else
    {
        yspawn = y + 8;
        ykill = y + ysiz;
    }
    
    var bub = instance_create(x + scrIRandomRange(4, xsiz - 4), yspawn, o19_CurrentBubble);
    bub.ysp = dir * scrChoose(0.4, 1, 1.2);
    bub.yspboost = dir * 0.5;
    bub.ykill = ykill;
    bub.image_index = bImg;
}
