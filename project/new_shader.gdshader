shader_type canvas_item;

uniform vec4 cor1: source_color = vec4(1,.8,1,1);
uniform vec4 cor2: source_color = vec4(1,.5,.9,1);

uniform float tamanho = 150.0;
uniform vec2 velocidade = vec2(0.2, 0.2);

void fragment() {
	vec2 pos = FRAGCOORD.xy / tamanho;
	pos -= TIME * velocidade;
	
	vec2 celula = floor(pos);
	float xadrez = mod(celula.x + celula.y, 2.0);
	
	COLOR = mix(cor1, cor2, xadrez);
}
