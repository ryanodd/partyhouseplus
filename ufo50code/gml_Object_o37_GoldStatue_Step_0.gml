if (!instance_exists(oTextBox))
{
    if (activate)
    {
        scrDrawTextBoxSplit(scrString("gold_statue"));
        
        with (oTextBox)
            height = 48;
        
        activate = false;
    }
}
