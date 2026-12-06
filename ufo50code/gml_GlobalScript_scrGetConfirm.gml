function scrGetConfirm(arg0, arg1)
{
    if (!instance_exists(oConfirm))
    {
        instance_create_depth(0, 0, 0, oConfirm);
        
        with (oConfirm)
        {
            if (arg0 != "")
                strUpper = scrString(arg0);
            else
                strUpper = "";
            
            if (arg1 != "")
                strLower = scrString(arg1);
            else
                strLower = "";
        }
    }
    
    return oConfirm.choice;
}
