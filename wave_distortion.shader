uniform float amplitude<
    string label = "Wave Strength";
    string widget_type = "slider";
    float minimum = 0.0;
    float maximum = 0.05;
    float step = 0.001;
> = 0.01;

uniform float frequency<
    string label = "Wave Frequency";
    string widget_type = "slider";
    float minimum = 1.0;
    float maximum = 30.0;
    float step = 0.5;
> = 8.0;

uniform float speed<
    string label = "Wave Speed";
    string widget_type = "slider";
    float minimum = 0.0;
    float maximum = 5.0;
    float step = 0.1;
> = 1.0;

uniform float zoom<
    string label = "Zoom (Hide Edges)";
    string widget_type = "slider";
    float minimum = 1.0;
    float maximum = 1.5;
    float step = 0.01;
> = 1.03;

float4 mainImage(VertData v_in) : TARGET
{
    float2 uv = v_in.uv;
    float t = elapsed_time * speed;

    uv = (uv - 0.5) / zoom + 0.5;

    uv.x += sin(v_in.uv.y * frequency + t) * amplitude;
    uv.y += cos(v_in.uv.x * frequency + t) * amplitude;

    uv = clamp(uv, 0.0, 1.0);
    return image.Sample(textureSampler, uv);
}