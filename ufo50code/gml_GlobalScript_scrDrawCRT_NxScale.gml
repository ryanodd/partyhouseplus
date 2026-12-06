function scrDrawCRT_NxScale(arg0, arg1, arg2)
{
    static _gridSettings = [[0.4, 1, 2], [0.6, 1, 0.5], [1.2, 1, 0.15], [1, 1, 0.2], [1.2, 1, 0.15], [1.2, 1, 0.15]];
    static _blurSettings = [[3.2, 1.43], [2.5, 1.4], [4.4, 1.65], [5.4, 1.65], [6.4, 1.68], [7.4, 1.71]];
    static _gridEffectSoftScaling = [0.5, 0.3, 0.35, 0.35, 0.35, 0.35];
    static _blurEffectSoftScaling = [0.3, 0.2, 0.4, 0.5, 0.6, 0.7];
    static resolution = array_create(2);
    
    var surfaceFlag = 1;
    var _currSetting = clamp(floor(arg2 - 3), 0, 5);
    surface_set_target(arg0[surfaceFlag]);
    gpu_set_tex_filter(false);
    var _scalex = window_get_fullscreen() ? min(arg2, window_get_width() / 384, 8) : min(8, window_get_width() / 384);
    var _scaley = window_get_fullscreen() ? min(arg2, window_get_height() / 216, 8) : min(8, window_get_height() / 216);
    draw_surface_stretched(arg0[0], 0, 0, surface_get_width(arg0[0]) * _scalex, surface_get_height(arg0[0]) * _scaley);
    surface_reset_target();
    surfaceFlag = !surfaceFlag;
    var current_effect_intensity = _gridSettings[_currSetting][2];
    
    if (arg1 == 1)
        current_effect_intensity *= _gridEffectSoftScaling[_currSetting];
    
    resolution[0] = 384 * _scalex;
    resolution[1] = 216 * _scaley;
    shader_set(shd_CRT_Nx);
    shader_set_uniform_f(CRT_Nx_pixelBorder, _gridSettings[_currSetting][0]);
    shader_set_uniform_f(CRT_Nx_scanline, _gridSettings[_currSetting][1]);
    shader_set_uniform_f(CRT_Nx_intensity, current_effect_intensity);
    shader_set_uniform_f(CRT_Nx_pixelSize, _scaley);
    shader_set_uniform_f_array(CRT_Nx_resolution, resolution);
    surface_set_target(arg0[surfaceFlag]);
    draw_surface(arg0[!surfaceFlag], 0, 0);
    surface_reset_target();
    shader_reset();
    surfaceFlag = !surfaceFlag;
    resolution[0] = 384 * arg2;
    resolution[1] = 216 * arg2;
    var blur_amount = _blurSettings[_currSetting][0];
    
    if (arg1 == 1)
        blur_amount *= _blurEffectSoftScaling[_currSetting];
    
    surface_set_target(arg0[surfaceFlag]);
    shader_set(shd_CRT_Blur_H);
    shader_set_uniform_f(CRT_blurHAmount, blur_amount);
    shader_set_uniform_f(CRT_blurHBrightness, _blurSettings[_currSetting][1]);
    shader_set_uniform_f(CRT_blurHSampleCount, arg2 * 5);
    shader_set_uniform_f_array(CRT_blurHResolution, resolution);
    draw_surface(arg0[!surfaceFlag], 0, 0);
    shader_reset();
    surface_reset_target();
    surfaceFlag = !surfaceFlag;
    var _blur_amt = (arg1 == 1) ? 1.71 : 2;
    shader_set(shd_CRT_Blur_V);
    shader_set_uniform_f(CRT_blurVAmount, _blur_amt);
    shader_set_uniform_f(CRT_blurVBrightness, _blur_amt * 0.65);
    shader_set_uniform_f(CRT_blurVSampleCount, clamp(arg2 * 2, 5, 10));
    shader_set_uniform_f_array(CRT_blurVResolution, resolution);
    surface_set_target(arg0[surfaceFlag]);
    draw_surface(arg0[!surfaceFlag], 0, 0);
    surface_reset_target();
    shader_reset();
    surfaceFlag = !surfaceFlag;
    shader_set(shd_CRT_NxVlines);
    shader_set_uniform_f(CRT_Nx_scanLineForceDark, 0.2);
    shader_set_uniform_f(CRT_Nx_scanLineWidth, max(2, arg2 / 3));
    shader_set_uniform_f(CRT_Nx_scanRGBPixelSize, _scalex);
    shader_set_uniform_f(CRT_Nx_scanRGBMaxMult, 1);
    shader_set_uniform_f(CRT_Nx_scanRGBMinMult, (arg2 <= 6) ? 1 : 0.95);
    shader_set_uniform_f(CRT_Nx_scanRGBBright, 0);
    surface_set_target(arg0[surfaceFlag]);
    draw_surface(arg0[!surfaceFlag], 0, 0);
    shader_reset();
    gpu_set_blendmode(bm_add);
    draw_surface_ext(arg0[!surfaceFlag], arg2 * 0.8, 0, 1, 1, 0, c_lime, (arg1 == 1) ? 0.07 : 0.15);
    draw_surface_ext(arg0[!surfaceFlag], arg2 * 1.6, 0, 1, 1, 0, c_red, (arg1 == 1) ? 0.07 : 0.15);
    gpu_set_blendmode(bm_normal);
    surface_reset_target();
    surfaceFlag = !surfaceFlag;
    
    if (arg2 >= 4)
    {
        surface_set_target(arg0[surfaceFlag]);
        shader_set(shd_CRT_Blur_H);
        shader_set_uniform_f(CRT_blurHAmount, 1.5);
        shader_set_uniform_f(CRT_blurHBrightness, 1.2);
        shader_set_uniform_f(CRT_blurHSampleCount, arg2);
        draw_surface(arg0[!surfaceFlag], 0, 0);
        shader_reset();
        surface_reset_target();
        surfaceFlag = !surfaceFlag;
    }
    
    gpu_set_tex_filter(true);
    draw_surface_stretched(arg0[!surfaceFlag], screenX, screenY, screenWidth, screenHeight);
    gpu_set_tex_filter(false);
}
