function scr46_score(arg0, arg1)
{
    global.g46_score[arg1] += arg0;
    global.g46_extscore += arg0;
    
    if (!instance_exists(o46_Mas))
        exit;
    
    with (o46_Mas)
    {
        if (global.g46_extscore >= extend[global.g46_extchain] && room != rm46_PhotoShoot06)
        {
            if (verify(o46_Mas))
                scrSfx(o46_Mas.soundExtendGet, 70);
            
            global.g46_extscore -= extend[global.g46_extchain];
            global.g46_continues++;
            
            if (global.g46_extchain < 7)
                global.g46_extchain++;
            
            extFlash = 60;
        }
        
        strScore[arg1] = string_format(global.g46_score[arg1], 6, 0);
        strScore[arg1] = string_replace_all(strScore[arg1], " ", "0");
        extbar = floor((global.g46_extscore / extend[global.g46_extchain]) * 6);
    }
}
