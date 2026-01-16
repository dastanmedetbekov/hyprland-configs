#version 320 es
precision highp float;

in vec2 v_texcoord;
out vec4 pixColor;
uniform sampler2D tex;

void main() {
    vec4 c = texture(tex, v_texcoord);
    // Конвертируем в оттенки серого
    float g = dot(c.rgb, vec3(0.2126, 0.7152, 0.0722));
    // Повышаем контраст: ещё чернее чёрное, ещё белее белое
    g = (g - 0.5) * 1.8 + 0.5;
    g = clamp(g, 0.0, 1.0);
    pixColor = vec4(vec3(g), c.a);
}

