uniform int arah_gerakan<
    string label = "Movement Direction";
    string widget_type = "select";
    int option_0_value = 0;
    string option_0_label = "Up-Down";
    int option_1_value = 1;
    string option_1_label = "Left-Right";
    int option_2_value = 2;
    string option_2_label = "Diagonal (Bottom-Left to Top-Right)";
    int option_3_value = 3;
    string option_3_label = "Diagonal (Top-Left to Bottom-Right)";
    int option_4_value = 4;
    string option_4_label = "Corner Bounce";
    int option_5_value = 5;
    string option_5_label = "Circular";
> = 0;

uniform float bounce_height<
    string label = "Movement Distance";
    string widget_type = "slider";
    float minimum = 0.0;
    float maximum = 0.4;
    float step = 0.005;
> = 0.05;

uniform float bounce_speed<
    string label = "Movement Speed";
    string widget_type = "slider";
    float minimum = 0.0;
    float maximum = 6.0;
    float step = 0.1;
> = 2.0;

uniform float zoom<
    string label = "Zoom (Hide Edges)";
    string widget_type = "slider";
    float minimum = 1.0;
    float maximum = 1.5;
    float step = 0.01;
> = 1.05;

float tri(float x)
{
    return abs(frac(x) * 2.0 - 1.0);
}

float4 mainImage(VertData v_in) : TARGET
{
    float2 uv = (v_in.uv - 0.5) / zoom + 0.5;

    float b = abs(sin(elapsed_time * bounce_speed)) - 0.5;
    float2 off = float2(0.0, 0.0);

    if (arah_gerakan == 0)
        off = float2(0.0, b);
    else if (arah_gerakan == 1)
        off = float2(b, 0.0);
    else if (arah_gerakan == 2)
        off = float2(b, -b);
    else if (arah_gerakan == 3)
        off = float2(b, b);
    else if (arah_gerakan == 4)
    {
        float T = elapsed_time * bounce_speed * 0.25;
        off = float2(tri(T) - 0.5, tri(T * 0.73) - 0.5);
    }
    else
    {
        float a = elapsed_time * bounce_speed;
        off = float2(cos(a), sin(a)) * 0.5;
    }

    uv += off * bounce_height;

    uv = clamp(uv, 0.0, 1.0);
    return image.Sample(textureSampler, uv);
}