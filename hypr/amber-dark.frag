#version 320 es
precision highp float;

in vec2 v_texcoord;
out vec4 pixColor;
uniform sampler2D tex;

void main() {
    vec4 c = texture(tex, v_texcoord);
    // Конвертируем в оттенки серого
    float g = dot(c.rgb, vec3(0.2126, 0.7152, 0.0722));
    // Снижаем яркость
    g = g * 0.7;
    // Янтарный цвет: (255, 191, 0) = rgb(1.0, 0.75, 0.0)
    pixColor = vec4(vec3(g * 1.0, g * 0.75, g * 0.0), c.a);
}

