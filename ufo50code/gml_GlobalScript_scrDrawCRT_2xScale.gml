function scrDrawCRT_2xScale(arg0, arg1)
{
    static resolution = [768, 432];
    
    var surfaceFlag = 1;
    surface_set_target(arg0[surfaceFlag]);
    gpu_set_tex_filter(false);
    draw_surface_ext(arg0[0], 0, 0, 2, 2, 0, c_white, 1);
    surface_reset_target();
    surfaceFlag = !surfaceFlag;
    shader_set(shd_CRT_2x);
    shader_set_uniform_f(CRT_2x_scanLineForce, (arg1 == 1) ? 0.07 : 0.25);
    shader_set_uniform_f(CRT_2x_scanRGBForce, (arg1 == 1) ? 0.05 : 0.1);
    surface_set_target(arg0[surfaceFlag]);
    draw_surface_ext(arg0[!surfaceFlag], 0, 0, 1, 1, 0, c_white, 1);
    surface_reset_target();
    shader_reset();
    surfaceFlag = !surfaceFlag;
    var _blur_amt = (arg1 == 1) ? 0.6 : 1;
    shader_set(shd_CRT_Blur_H);
    shader_set_uniform_f(CRT_blurHAmount, _blur_amt * 3);
    shader_set_uniform_f(CRT_blurHBrightness, (arg1 == 1) ? (_blur_amt * 1.8) : (_blur_amt * 1.43));
    shader_set_uniform_f(CRT_blurHSampleCount, 4);
    shader_set_uniform_f_array(CRT_blurHResolution, resolution);
    surface_set_target(arg0[surfaceFlag]);
    draw_surface_ext(arg0[!surfaceFlag], 0, 0, 1, 1, 0, c_white, 1);
    surface_reset_target();
    shader_reset();
    surfaceFlag = !surfaceFlag;
    _blur_amt = 0.4;
    shader_set(shd_CRT_Blur_V);
    shader_set_uniform_f(CRT_blurVAmount, _blur_amt * 2);
    shader_set_uniform_f(CRT_blurVBrightness, _blur_amt * 3.5);
    shader_set_uniform_f(CRT_blurVSampleCount, 20);
    shader_set_uniform_f_array(CRT_blurVResolution, resolution);
    surface_set_target(arg0[surfaceFlag]);
    draw_surface(arg0[!surfaceFlag], 0, 0);
    surface_reset_target();
    shader_reset();
    surfaceFlag = !surfaceFlag;
    gpu_set_tex_filter(true);
    draw_surface_stretched(arg0[!surfaceFlag], screenX, screenY, screenWidth, screenHeight);
    gpu_set_tex_filter(false);
}
