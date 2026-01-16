#version 320 es
precision highp float;

in vec2 v_texcoord;
out vec4 pixColor;
uniform sampler2D tex;

void main() {
    vec4 c = texture(tex, v_texcoord);
    // Стандартная сепия
    float r = c.r * 0.393 + c.g * 0.769 + c.b * 0.189;
    float g = c.r * 0.349 + c.g * 0.686 + c.b * 0.168;
    float b = c.r * 0.272 + c.g * 0.534 + c.b * 0.131;
    // Темнее всё (~60% яркости)
    vec3 sepia = vec3(r, g, b) * 0.6;
    pixColor = vec4(sepia, c.a);
}

