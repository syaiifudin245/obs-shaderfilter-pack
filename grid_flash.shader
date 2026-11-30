uniform int mode_kotak<
    string label = "Grid Flash Count";
    string widget_type = "select";
    int option_0_value = 0;
    string option_0_label = "1 (Full Screen)";
    int option_1_value = 1;
    string option_1_label = "4 Cells (2 x 2)";
    int option_2_value = 2;
    string option_2_label = "8 Cells (4 x 2)";
    int option_3_value = 3;
    string option_3_label = "16 Cells (4 x 4)";
> = 3;

uniform int pola_kedip<
    string label = "Flash Pattern";
    string widget_type = "select";
    int option_0_value = 0;
    string option_0_label = "Alternating (Checkerboard / Diagonal)";
    int option_1_value = 1;
    string option_1_label = "Sequential Clockwise";
> = 1;

uniform float kecepatan_kedip<
    string label = "Flash Speed (Flashes/Sec)";
    string widget_type = "slider";
    float minimum = 0.2;
    float maximum = 4.0;
    float step = 0.1;
> = 1.5;

uniform float lama_menyala<
    string label = "Flash Decay (Fade Out)";
    string widget_type = "slider";
    float minimum = 0.1;
    float maximum = 1.0;
    float step = 0.05;
> = 0.5;

uniform float kecerahan_kedip<
    string label = "Flash Intensity";
    string widget_type = "slider";
    float minimum = 0.0;
    float maximum = 1.0;
    float step = 0.05;
> = 0.7;

// Stable modulo helper (alternative to fmod)
float md(float a, float b)
{
    float q = floor(a / b + 0.001);
    return a - q * b;
}

float4 mainImage(VertData v_in) : TARGET
{
    float4 warna = image.Sample(textureSampler, v_in.uv);

    // Grid dimensions
    float cols = 1.0;
    float rows = 1.0;
    if (mode_kotak == 1) { cols = 2.0; rows = 2.0; }
    else if (mode_kotak == 2) { cols = 4.0; rows = 2.0; }
    else if (mode_kotak == 3) { cols = 4.0; rows = 4.0; }

    // Current cell coordinates for this pixel
    float cx = min(floor(v_in.uv.x * cols), cols - 1.0);
    float cy = min(floor(v_in.uv.y * rows), rows - 1.0);

    // Current flash step and phase
    float langkah = floor(elapsed_time * kecepatan_kedip);
    float fase = frac(elapsed_time * kecepatan_kedip);

    // Clockwise spiral order starting from top-left corner
    float r = min(min(cx, cy), min(cols - 1.0 - cx, rows - 1.0 - cy));
    float x0 = r;
    float x1 = cols - 1.0 - r;
    float y0 = r;
    float y1 = rows - 1.0 - r;
    float w = x1 - x0 + 1.0;
    float h = y1 - y0 + 1.0;
    float pos;
    if (cy == y0)
        pos = cx - x0;
    else if (cx == x1)
        pos = (w - 1.0) + (cy - y0);
    else if (cy == y1)
        pos = (w - 1.0) + (h - 1.0) + (x1 - cx);
    else
        pos = 2.0 * (w - 1.0) + (h - 1.0) + (y1 - cy);

    // Checkerboard / diagonal: two alternating groups
    float papan = md(cx + cy, 2.0);
    float gilir2 = md(langkah, 2.0);

    bool menyala = false;

    if (mode_kotak == 0)
    {
        // Full screen, pattern has no effect
        menyala = true;
    }
    else if (mode_kotak == 1)
    {
        if (pola_kedip == 0)
            menyala = (abs(papan - gilir2) < 0.5);
        else
            menyala = (abs(pos - md(langkah, 4.0)) < 0.5);
    }
    else if (mode_kotak == 2)
    {
        if (pola_kedip == 0)
            menyala = (abs(papan - gilir2) < 0.5);
        else
            menyala = (abs(md(pos, 4.0) - md(langkah, 4.0)) < 0.5);
    }
    else
    {
        if (pola_kedip == 0)
            menyala = (abs(papan - gilir2) < 0.5);
        else
        {
            if (r < 0.5)
                menyala = (abs(md(pos, 6.0) - md(langkah, 6.0)) < 0.5);
            else
                menyala = (abs(papan - gilir2) < 0.5);
        }
    }

    if (menyala)
    {
        float kuat = (1.0 - smoothstep(0.0, lama_menyala, fase)) * kecerahan_kedip;
        warna.rgb = lerp(warna.rgb, float3(1.0, 1.0, 1.0), kuat);
    }

    return warna;
}