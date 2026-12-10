# Replaces the game's "distortion_perlin" shader, which nearly every image
# uses. The original hashes 32 noise corners per pixel and layer: 52 of the 61 ms
# per frame on a Mali-G31, where 16-bit floats also break its noise.
#
# STP_ORIGINAL_SHADER=1    Keeps the game's shader.

# After the game's own registration at -5.
init -4 python hide:

    import os

    if not os.environ.get("STP_ORIGINAL_SHADER"):

        renpy.register_shader(
            "distortion_perlin",

            variables="""
            uniform sampler2D tex0;
            uniform float u_time;
            uniform vec4 u_viewport;
            attribute vec2 a_tex_coord;
            varying vec2 v_tex_coord;
            varying vec4 v_stp_phase;
            uniform float u_frame;
            uniform float u_speed;
            uniform float u_distortion;
            uniform float u_distortion2;
            uniform float u_scale;
            uniform float u_scale2;
            uniform float u_static;
            uniform float u_vignette;
            uniform float u_interlacing;
            uniform float u_interlacing_y;
            uniform float u_debug;
            """,

            # Precedes the declarations above and replaces the engine's mediump.
            fragment_functions="""
            precision highp float;
            """,

            # The distortion changes 24 / u_frame times per second.
            vertex_250="""
            float stp_frame = floor(u_time * (24. / u_frame));
            v_stp_phase = vec4(
                mod(stp_frame, 628.),
                mod(stp_frame * u_speed, 628.),
                mod(stp_frame * 2.399, 6.2832),
                mod(stp_frame * 3.883, 6.2832));
            """,

            # Runs after renpy.texture at 200 and replaces its colour.
            fragment_210="""
            vec2 stp_uv = v_tex_coord.xy;
            vec2 stp_center = stp_uv - 0.5;
            vec2 stp_edge = 0.5 - abs(stp_center);
            float stp_mask = smoothstep(-0.01, 0.11, min(stp_edge.x, stp_edge.y));

            vec2 stp_p = stp_uv * u_scale2 * 2.4;
            vec2 stp_shift = sin(stp_p + 3. * sin(stp_p.yx * 0.7 + v_stp_phase.z) + v_stp_phase.wz) * (0.6 * u_distortion2);

            // These are left out where they move the image by less than a quarter pixel.
            if (u_distortion * u_viewport.p > 0.25) {
                stp_p = stp_uv * u_scale * 4.;
                stp_shift += sign(sin(stp_p + 2. * sin(stp_p.yx * 0.7 + v_stp_phase.y) + v_stp_phase.yx)) * u_distortion;
            }

            if (u_interlacing * u_viewport.p > 0.25) {
                stp_shift.x -= (sin(stp_uv.y * u_interlacing_y + v_stp_phase.x) * 0.5 + 0.5) * u_interlacing;
            }

            vec4 stp_color = texture2D(tex0, stp_uv + stp_shift * stp_mask, 0.);

            // Grain and vignette leave transparent pixels as they are.
            if (stp_color.a > 0.) {
                vec3 stp_hash = fract((stp_center * u_viewport.pq + v_stp_phase.x * vec2(17., 59.)).xyx * 0.1031);
                stp_hash += dot(stp_hash, stp_hash.yzx + 33.33);
                float stp_static = fract((stp_hash.x + stp_hash.y) * stp_hash.z);

                stp_color.rgb -= max(stp_color.rgb - stp_static, 0.) * u_static;
                stp_color.rgb *= 1. - dot(stp_center, stp_center) * u_vignette;
            }

            gl_FragColor = stp_color;
            """)
