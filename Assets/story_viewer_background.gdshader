shader_type canvas_item;



//thanks to iq for the grad and noise fxns: https://www.shadertoy.com/view/XdXGW8
vec2 grad( ivec2 z )  // replace this anything that returns a random vector
{
    // 2D to 1D  (feel free to replace by some other)
    int n = z.x+z.y*11111;

    // Hugo Elias hash (feel free to replace by another one)
    n = (n<<13)^n;
    n = (n*(n*n*15731+789221)+1376312589)>>16;

    n &= 7;
    vec2 gr = vec2((float(n&1)),(float(n>>1)))*2.0-1.0;
    return ( n>=6 ) ? vec2(0.0,gr.x) : (( n>=4 ) ? vec2(gr.x,0.0) : gr);
}

float noise( in vec2 p )
{
    ivec2 i = ivec2(floor( p ));
     vec2 f =       fract( p );

	vec2 u = f*f*(3.0-2.0*f); // feel free to replace by a quintic smoothstep instead

    return mix( mix( dot( grad( i+ivec2(0,0) ), f-vec2(0.0,0.0) ),
                     dot( grad( i+ivec2(1,0) ), f-vec2(1.0,0.0) ), u.x),
                mix( dot( grad( i+ivec2(0,1) ), f-vec2(0.0,1.0) ),
                     dot( grad( i+ivec2(1,1) ), f-vec2(1.0,1.0) ), u.x), u.y);
}

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {

	
	vec2 uv = UV;
	
	
	float f = .8*sin(TIME/5.)*abs(UV.x-.5);
    
	
	
	
    mat2 m = mat2(vec2(1.6,  1.2), vec2(-1.2,  1.6));
	f += 0.5000*noise( uv ); uv = m*uv+(TIME/5.);
	f += 0.2500*noise( uv ); uv = m*uv+(TIME/5.);
	f += 0.1250*noise( uv ); uv = m*uv+(TIME/5.);
	


	f = 0.5 + 0.5*f;

	//f *= smoothstep(.0,.3,length(UV-.5))-smoothstep(.3,.4,length(UV-.5))+smoothstep(.1,.2,length(UV-.5));

	

	vec3 col = f*vec3(1.4,1.8,.4*f);
	

	vec4 pixelcolor = texture(TEXTURE,vec2(col.z,mix(col.x,col.y,col.x)));
	
	


	//pixelcolor.rgb = step(.3,fract(pixelcolor.rgb));
	
	COLOR = vec4(pixelcolor);
	// Called for every pixel the material is visible on.
}
// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
