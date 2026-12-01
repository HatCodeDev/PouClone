/// @desc Dibujo de Fondos Temáticos para cada Habitación (Sala, Dormitorio, Cocina, Baño)

var _baseboard_top = 705;
var _floor_y        = 730;

// Paleta general
var _c_white = c_white;

switch (room) {
    // ========================================================
    // 1. SALA / SALA DE JUEGOS (rm_sala)
    // ========================================================
    case rm_sala:
        // 1.1 Pared con papel tapiz a rayas elegantes
        var _wall_base   = make_color_rgb(250, 240, 222);
        var _wall_stripe = make_color_rgb(238, 226, 204);
        
        draw_set_color(_wall_base);
        draw_rectangle(0, 0, room_width, _baseboard_top, false);
        
        draw_set_color(_wall_stripe);
        for (var _sx = 0; _sx < room_width; _sx += 48) {
            draw_rectangle(_sx, 0, _sx + 24, _baseboard_top, false);
        }
        
        // Cornisa superior de techo
        draw_set_color(make_color_rgb(228, 212, 185));
        draw_rectangle(0, 0, room_width, 22, false);
        draw_set_color(make_color_rgb(195, 178, 150));
        draw_line_width(0, 22, room_width, 22, 2);
        
        // 1.2 Cuadro Decorativo Retro Arcade (Izquierda: x: 70 a 210, y: 240 a 410)
        var _fx1 = 70, _fy1 = 240, _fx2 = 210, _fy2 = 410;
        draw_set_alpha(0.25);
        draw_set_color(c_black);
        draw_roundrect(_fx1 + 4, _fy1 + 5, _fx2 + 4, _fy2 + 5, false);
        draw_set_alpha(1.0);
        
        // Marco de madera
        draw_set_color(make_color_rgb(130, 85, 45));
        draw_roundrect(_fx1, _fy1, _fx2, _fy2, false);
        draw_set_color(make_color_rgb(75, 48, 25));
        draw_roundrect(_fx1, _fy1, _fx2, _fy2, true);
        
        // Paspartú blanco crema
        draw_set_color(make_color_rgb(252, 248, 238));
        draw_roundrect(_fx1 + 8, _fy1 + 8, _fx2 - 8, _fy2 - 8, false);
        
        // Arte: Consola / Gamepad Retro
        var _acx = (_fx1 + _fx2) * 0.5;
        var _acy = (_fy1 + _fy2) * 0.5;
        draw_set_color(make_color_rgb(40, 35, 55));
        draw_roundrect(_acx - 45, _acy - 45, _acx + 45, _acy + 45, false);
        
        // D-Pad plateado
        draw_set_color(make_color_rgb(220, 220, 230));
        draw_rectangle(_acx - 24, _acy - 7, _acx + 24, _acy + 7, false);
        draw_rectangle(_acx - 7, _acy - 24, _acx + 7, _acy + 24, false);
        
        // Botones arcade
        draw_set_color(make_color_rgb(235, 60, 60));
        draw_circle(_acx + 27, _acy - 11, 7, false);
        draw_set_color(make_color_rgb(245, 195, 40));
        draw_circle(_acx + 27, _acy + 11, 7, false);
        
        // 1.3 Estante de Madera con Trofeo y Planta (Derecha: x: 510 a 655, y: 380 a 395)
        var _sx1 = 510, _sy1 = 380, _sx2 = 655, _sy2 = 395;
        draw_set_alpha(0.25);
        draw_set_color(c_black);
        draw_roundrect(_sx1 + 3, _sy1 + 4, _sx2 + 3, _sy2 + 4, false);
        draw_set_alpha(1.0);
        
        // Tabla de repisa
        draw_set_color(make_color_rgb(130, 85, 45));
        draw_roundrect(_sx1, _sy1, _sx2, _sy2, false);
        draw_set_color(make_color_rgb(75, 48, 25));
        draw_roundrect(_sx1, _sy1, _sx2, _sy2, true);
        
        // Ménsulas de soporte
        draw_set_color(make_color_rgb(95, 60, 30));
        draw_triangle(_sx1 + 20, _sy2, _sx1 + 35, _sy2, _sx1 + 20, _sy2 + 25, false);
        draw_triangle(_sx2 - 35, _sy2, _sx2 - 20, _sy2, _sx2 - 20, _sy2 + 25, false);
        
        // Trofeo de Campeón Pou (x: 545)
        var _tcx = 545, _tby = _sy1;
        draw_set_color(make_color_rgb(60, 45, 30));
        draw_rectangle(_tcx - 16, _tby - 12, _tcx + 16, _tby, false);
        draw_set_color(make_color_rgb(215, 160, 30));
        draw_rectangle(_tcx - 12, _tby - 20, _tcx + 12, _tby - 12, false);
        
        draw_set_color(make_color_rgb(245, 195, 40));
        draw_triangle(_tcx - 18, _tby - 55, _tcx + 18, _tby - 55, _tcx, _tby - 25, false);
        draw_rectangle(_tcx - 10, _tby - 55, _tcx + 10, _tby - 25, false);
        draw_ellipse(_tcx - 18, _tby - 60, _tcx + 18, _tby - 50, false);
        draw_set_color(make_color_rgb(255, 225, 85));
        draw_ellipse(_tcx - 14, _tby - 58, _tcx + 14, _tby - 52, false);
        
        // Asas del trofeo
        draw_set_color(make_color_rgb(215, 160, 30));
        draw_ellipse(_tcx - 28, _tby - 52, _tcx - 12, _tby - 32, true);
        draw_ellipse(_tcx + 12, _tby - 52, _tcx + 28, _tby - 32, true);
        
        // Maceta de Terracota y Planta (x: 618)
        var _pcx = 618, _pby = _sy1;
        draw_set_color(make_color_rgb(205, 100, 60));
        draw_triangle(_pcx - 16, _pby - 28, _pcx + 16, _pby - 28, _pcx, _pby, false);
        draw_rectangle(_pcx - 12, _pby - 28, _pcx + 12, _pby, false);
        draw_roundrect(_pcx - 18, _pby - 34, _pcx + 18, _pby - 26, false);
        
        // Hojas redondeadas
        draw_set_color(make_color_rgb(75, 165, 60));
        draw_circle(_pcx - 8, _pby - 42, 10, false);
        draw_circle(_pcx + 8, _pby - 42, 10, false);
        draw_set_color(make_color_rgb(95, 185, 75));
        draw_circle(_pcx, _pby - 50, 11, false);
        draw_set_color(make_color_rgb(60, 145, 45));
        draw_circle(_pcx - 14, _pby - 34, 7, false);
        draw_circle(_pcx + 14, _pby - 34, 7, false);
        
        // 1.4 Zócalo de madera
        draw_set_color(make_color_rgb(105, 68, 38));
        draw_rectangle(0, _baseboard_top, room_width, _floor_y, false);
        draw_set_color(make_color_rgb(145, 98, 58));
        draw_rectangle(0, _baseboard_top, room_width, _baseboard_top + 5, false);
        draw_set_color(make_color_rgb(70, 42, 20));
        draw_line_width(0, _floor_y, room_width, _floor_y, 2);
        
        // 1.5 Suelo de Parquet de Madera Pulida
        var _floor_wood = make_color_rgb(208, 168, 118);
        var _floor_line = make_color_rgb(168, 128, 82);
        draw_set_color(_floor_wood);
        draw_rectangle(0, _floor_y, room_width, room_height, false);
        
        // Tablones horizontales y juntas escalonadas
        for (var _py = _floor_y; _py < room_height; _py += 65) {
            draw_set_color(_floor_line);
            draw_line_width(0, _py, room_width, _py, 2);
            var _poffset = ((_py div 65) % 2) * 90;
            for (var _px = _poffset; _px < room_width; _px += 180) {
                draw_line_width(_px, _py, _px, min(room_height, _py + 65), 2);
            }
        }
        
        // Sombra de contacto suave bajo el zócalo
        draw_set_alpha(0.2);
        draw_set_color(c_black);
        draw_rectangle(0, _floor_y, room_width, _floor_y + 16, false);
        draw_set_alpha(1.0);
        break;

    // ========================================================
    // 2. DORMITORIO / BEDROOM (rm_dormitorio)
    // ========================================================
    case rm_dormitorio:
        var _lamp_active = variable_global_exists("pou_lamp_on") ? global.pou_lamp_on : true;
        
        // 2.1 Pared con cielo nocturno e iluminación según lámpara
        var _dw_c1 = _lamp_active ? make_color_rgb(72, 88, 128) : make_color_rgb(22, 28, 48);
        var _dw_c2 = _lamp_active ? make_color_rgb(92, 110, 152) : make_color_rgb(32, 42, 68);
        draw_rectangle_color(0, 0, room_width, _baseboard_top, _dw_c1, _dw_c1, _dw_c2, _dw_c2, false);
        
        // Estrellas y lunas de papel tapiz
        var _star_alpha = _lamp_active ? 0.35 : 0.65;
        draw_set_alpha(_star_alpha);
        draw_set_color(make_color_rgb(255, 235, 150));
        
        for (var _wr = 40; _wr < _baseboard_top - 20; _wr += 75) {
            var _wshift = ((_wr div 75) % 2) * 45;
            for (var _wc = 25 + _wshift; _wc < room_width; _wc += 90) {
                // Estrellita brillante de 4 puntas
                draw_line_width(_wc - 4, _wr, _wc + 4, _wr, 1.5);
                draw_line_width(_wc, _wr - 4, _wc, _wr + 4, 1.5);
                draw_circle(_wc, _wr, 1, false);
                
                // Lunita creciente ocasional
                if ((_wr + _wc) % 180 == 0) {
                    var _lx = _wc + 35;
                    var _ly = _wr + 25;
                    draw_circle(_lx, _ly, 5, false);
                    draw_set_color(_dw_c1);
                    draw_circle(_lx + 2, _ly - 1, 4, false);
                    draw_set_color(make_color_rgb(255, 235, 150));
                }
            }
        }
        draw_set_alpha(1.0);
        
        // 2.2 Ventana Arqueada con Cielo Nocturno (Izquierda: x: 65 a 205, y: 220 a 420)
        var _wx1 = 65, _wy1 = 220, _wx2 = 205, _wy2 = 420;
        draw_set_alpha(0.25);
        draw_set_color(c_black);
        draw_roundrect(_wx1 + 4, _wy1 + 5, _wx2 + 4, _wy2 + 5, false);
        draw_set_alpha(1.0);
        
        // Marco de madera claro
        draw_set_color(make_color_rgb(235, 228, 215));
        draw_roundrect(_wx1, _wy1, _wx2, _wy2, false);
        draw_set_color(make_color_rgb(160, 150, 135));
        draw_roundrect(_wx1, _wy1, _wx2, _wy2, true);
        
        // Cristal / Exterior noche
        draw_set_color(make_color_rgb(15, 20, 38));
        draw_roundrect(_wx1 + 10, _wy1 + 10, _wx2 - 10, _wy2 - 10, false);
        
        // Luna creciente exterior sonriente
        var _mcx = _wx1 + 48, _mcy = _wy1 + 45;
        draw_set_color(make_color_rgb(255, 230, 120));
        draw_circle(_mcx, _mcy, 18, false);
        draw_set_color(make_color_rgb(15, 20, 38));
        draw_circle(_mcx + 6, _mcy - 3, 15, false);
        
        // Estrellas titilantes en la ventana
        draw_set_color(c_white);
        draw_circle(_wx2 - 35, _wy1 + 35, 2, false);
        draw_circle(_wx2 - 24, _wy1 + 60, 2, false);
        draw_circle(_wx1 + 38, _wy2 - 40, 2, false);
        
        // Travesaño de madera
        draw_set_color(make_color_rgb(235, 228, 215));
        draw_line_width((_wx1 + _wx2) * 0.5, _wy1 + 10, (_wx1 + _wx2) * 0.5, _wy2 - 10, 4);
        draw_line_width(_wx1 + 10, (_wy1 + _wy2) * 0.5 + 10, _wx2 - 10, (_wy1 + _wy2) * 0.5 + 10, 4);
        
        // Cortinas recogidas a los lados (Lavanda suave)
        var _curt_c = make_color_rgb(140, 155, 200);
        draw_set_color(_curt_c);
        draw_triangle(_wx1 - 6, _wy1, _wx1 + 30, _wy1, _wx1 + 12, (_wy1 + _wy2) * 0.5, false);
        draw_triangle(_wx1 - 6, _wy1, _wx1 + 12, (_wy1 + _wy2) * 0.5, _wx1 - 6, _wy2 + 10, false);
        
        draw_triangle(_wx2 + 6, _wy1, _wx2 - 30, _wy1, _wx2 - 12, (_wy1 + _wy2) * 0.5, false);
        draw_triangle(_wx2 + 6, _wy1, _wx2 - 12, (_wy1 + _wy2) * 0.5, _wx2 + 6, _wy2 + 10, false);
        
        // Cintas doradas de las cortinas
        draw_set_color(make_color_rgb(245, 195, 50));
        draw_roundrect(_wx1 + 6, (_wy1 + _wy2) * 0.5 - 4, _wx1 + 18, (_wy1 + _wy2) * 0.5 + 4, false);
        draw_roundrect(_wx2 - 18, (_wy1 + _wy2) * 0.5 - 4, _wx2 - 6, (_wy1 + _wy2) * 0.5 + 4, false);
        
        // 2.3 Cuadro de Nube Dormida Colgante (Derecha: x: 525 a 645, y: 250 a 380)
        var _px1 = 525, _py1 = 250, _px2 = 645, _py2 = 380;
        draw_set_alpha(0.25);
        draw_set_color(c_black);
        draw_roundrect(_px1 + 3, _py1 + 4, _px2 + 3, _py2 + 4, false);
        draw_set_alpha(1.0);
        
        draw_set_color(make_color_rgb(185, 135, 80));
        draw_roundrect(_px1, _py1, _px2, _py2, false);
        draw_set_color(make_color_rgb(95, 60, 30));
        draw_roundrect(_px1, _py1, _px2, _py2, true);
        draw_set_color(make_color_rgb(248, 245, 235));
        draw_roundrect(_px1 + 8, _py1 + 8, _px2 - 8, _py2 - 8, false);
        
        // Nube dormida en el cuadro
        var _ncx = (_px1 + _px2) * 0.5;
        var _ncy = (_py1 + _py2) * 0.5;
        draw_set_color(make_color_rgb(165, 200, 240));
        draw_ellipse(_ncx - 28, _ncy - 12, _ncx + 28, _ncy + 18, false);
        draw_circle(_ncx - 12, _ncy - 10, 15, false);
        draw_circle(_ncx + 10, _ncy - 12, 17, false);
        
        draw_set_color(make_color_rgb(80, 100, 140));
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_text_transformed(_ncx, _ncy + 2, "z Z", 1.1, 1.1, 0);
        
        // Cordel y clavo de sujeción
        draw_set_color(make_color_rgb(215, 180, 120));
        draw_line_width(_ncx, _py1, _ncx, _py1 - 25, 2);
        draw_set_color(make_color_rgb(225, 185, 50));
        draw_circle(_ncx, _py1 - 25, 4, false);
        
        // 2.4 Zócalo de madera
        draw_set_color(make_color_rgb(85, 55, 30));
        draw_rectangle(0, _baseboard_top, room_width, _floor_y, false);
        draw_set_color(make_color_rgb(125, 85, 50));
        draw_rectangle(0, _baseboard_top, room_width, _baseboard_top + 5, false);
        draw_set_color(make_color_rgb(50, 30, 15));
        draw_line_width(0, _floor_y, room_width, _floor_y, 2);
        
        // 2.5 Suelo de madera cálida
        var _df_c1 = _lamp_active ? make_color_rgb(175, 125, 85) : make_color_rgb(95, 68, 48);
        var _df_c2 = _lamp_active ? make_color_rgb(145, 100, 65) : make_color_rgb(75, 50, 32);
        draw_set_color(_df_c1);
        draw_rectangle(0, _floor_y, room_width, room_height, false);
        
        for (var _dy = _floor_y; _dy < room_height; _dy += 65) {
            draw_set_color(_df_c2);
            draw_line_width(0, _dy, room_width, _dy, 2);
            var _doffset = ((_dy div 65) % 2) * 90;
            for (var _dx = _doffset; _dx < room_width; _dx += 180) {
                draw_line_width(_dx, _dy, _dx, min(room_height, _dy + 65), 2);
            }
        }
        
        // 2.6 Alfombra Ovalada Esponjosa de Dormitorio (Bajo los pies de Pou: x: 130 a 590, y: 742 a 880)
        var _rx1 = 130, _ry1 = 742, _rx2 = 590, _ry2 = 880;
        var _rug_outer = _lamp_active ? make_color_rgb(180, 205, 230) : make_color_rgb(85, 100, 125);
        var _rug_inner = _lamp_active ? make_color_rgb(238, 244, 252) : make_color_rgb(120, 135, 160);
        
        draw_set_alpha(0.2);
        draw_set_color(c_black);
        draw_ellipse(_rx1 + 2, _ry1 + 4, _rx2 + 2, _ry2 + 4, false);
        draw_set_alpha(1.0);
        
        draw_set_color(_rug_outer);
        draw_ellipse(_rx1, _ry1, _rx2, _ry2, false);
        draw_set_color(_rug_inner);
        draw_ellipse(_rx1 + 10, _ry1 + 8, _rx2 - 10, _ry2 - 8, false);
        
        // Costura decorativa
        draw_set_color(_rug_outer);
        draw_ellipse(_rx1 + 25, _ry1 + 20, _rx2 - 25, _ry2 - 20, true);
        break;

    // ========================================================
    // 3. COCINA / KITCHEN (rm_cocina)
    // ========================================================
    case rm_cocina:
        // 3.1 Azulejos estilo metro en la pared (Subway tiles)
        draw_set_color(make_color_rgb(255, 248, 235));
        draw_rectangle(0, 0, room_width, _baseboard_top, false);
        
        var _tile_h = 36;
        var _tile_w = 72;
        var _grout_col = make_color_rgb(230, 218, 195);
        
        for (var _ty = 0; _ty < _baseboard_top; _ty += _tile_h) {
            var _row_idx = _ty div _tile_h;
            var _tx_offset = (_row_idx % 2) * (_tile_w div 2);
            
            draw_set_color(_grout_col);
            draw_line_width(0, _ty, room_width, _ty, 2);
            
            for (var _tx = -_tile_w + _tx_offset; _tx < room_width + _tile_w; _tx += _tile_w) {
                draw_set_color(_grout_col);
                draw_line_width(_tx, _ty, _tx, min(_baseboard_top, _ty + _tile_h), 2);
                
                // Bisel sutil de brillo en azulejo
                draw_set_color(make_color_rgb(255, 255, 250));
                draw_line(_tx + 2, _ty + 2, _tx + _tile_w - 2, _ty + 2);
            }
        }
        
        // 3.2 Cenefa a Cuadros Retro Bistró (y: 480 a 516)
        var _cb_y1 = 480, _cb_y2 = 516;
        draw_set_color(make_color_rgb(215, 65, 50)); // Rojo cereza
        draw_rectangle(0, _cb_y1, room_width, _cb_y2, false);
        draw_set_color(make_color_rgb(155, 40, 30));
        draw_line_width(0, _cb_y1, room_width, _cb_y1, 2);
        draw_line_width(0, _cb_y2, room_width, _cb_y2, 2);
        
        var _sq = 18;
        draw_set_color(make_color_rgb(255, 252, 245));
        for (var _cx = 0; _cx < room_width; _cx += _sq * 2) {
            draw_rectangle(_cx, _cb_y1, _cx + _sq, _cb_y1 + _sq, false);
            draw_rectangle(_cx + _sq, _cb_y1 + _sq, _cx + _sq * 2, _cb_y2, false);
        }
        
        // 3.3 Reloj de Cocina de Pared (Centro superior: x: 360, y: 255)
        var _rcx = 360, _rcy = 255, _rr = 38;
        draw_set_alpha(0.25);
        draw_set_color(c_black);
        draw_ellipse(_rcx - _rr - 2, _rcy - _rr + 1, _rcx + _rr + 4, _rcy + _rr + 5, false);
        draw_set_alpha(1.0);
        
        draw_set_color(make_color_rgb(215, 65, 50));
        draw_circle(_rcx, _rcy, _rr, false);
        draw_set_color(make_color_rgb(155, 40, 30));
        draw_circle(_rcx, _rcy, _rr, true);
        
        draw_set_color(make_color_rgb(255, 255, 248));
        draw_circle(_rcx, _rcy, _rr - 6, false);
        draw_set_color(make_color_rgb(190, 180, 165));
        draw_circle(_rcx, _rcy, _rr - 6, true);
        
        // Números / Marcas 12, 3, 6, 9
        draw_set_color(make_color_rgb(60, 45, 30));
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_text_transformed(_rcx, _rcy - _rr + 15, "12", 0.75, 0.75, 0);
        draw_text_transformed(_rcx, _rcy + _rr - 15, "6", 0.75, 0.75, 0);
        draw_text_transformed(_rcx + _rr - 15, _rcy, "3", 0.75, 0.75, 0);
        draw_text_transformed(_rcx - _rr + 15, _rcy, "9", 0.75, 0.75, 0);
        
        // Manecillas animadas
        draw_set_color(make_color_rgb(50, 35, 20));
        draw_line_width(_rcx, _rcy, _rcx + 14, _rcy - 10, 3); // Horas
        
        var _min_angle = (anim_t * 0.8) % 360;
        var _mx = _rcx + lengthdir_x(20, _min_angle);
        var _my = _rcy + lengthdir_y(20, _min_angle);
        draw_set_color(make_color_rgb(215, 65, 50));
        draw_line_width(_rcx, _rcy, _mx, _my, 2); // Minutero
        draw_set_color(make_color_rgb(50, 35, 20));
        draw_circle(_rcx, _rcy, 3, false);
        
        // 3.4 Estante de Especias y Frascos (Izquierda: x: 60 a 215, y: 405 a 420)
        var _ksx1 = 60, _ksy1 = 405, _ksx2 = 215, _ksy2 = 420;
        draw_set_alpha(0.25);
        draw_set_color(c_black);
        draw_roundrect(_ksx1 + 2, _ksy1 + 3, _ksx2 + 2, _ksy2 + 3, false);
        draw_set_alpha(1.0);
        
        draw_set_color(make_color_rgb(165, 115, 65));
        draw_roundrect(_ksx1, _ksy1, _ksx2, _ksy2, false);
        draw_set_color(make_color_rgb(105, 65, 30));
        draw_roundrect(_ksx1, _ksy1, _ksx2, _ksy2, true);
        draw_triangle(_ksx1 + 15, _ksy2, _ksx1 + 28, _ksy2, _ksx1 + 15, _ksy2 + 20, false);
        draw_triangle(_ksx2 - 28, _ksy2, _ksx2 - 15, _ksy2, _ksx2 - 15, _ksy2 + 20, false);
        
        // Tarro de Mermelada de Fresa
        var _jx = 95, _jy = _ksy1;
        draw_set_color(make_color_rgb(235, 65, 80));
        draw_roundrect(_jx - 14, _jy - 35, _jx + 14, _jy, false);
        draw_set_color(c_white);
        draw_roundrect(_jx - 16, _jy - 42, _jx + 16, _jy - 34, false);
        draw_set_color(make_color_rgb(215, 50, 50));
        draw_roundrect(_jx - 16, _jy - 42, _jx + 16, _jy - 34, true);
        draw_set_color(make_color_rgb(255, 255, 245));
        draw_roundrect(_jx - 8, _jy - 25, _jx + 8, _jy - 10, false);
        
        // Pote de Miel
        var _hx = 140, _hy = _ksy1;
        draw_set_color(make_color_rgb(245, 180, 40));
        draw_ellipse(_hx - 14, _hy - 32, _hx + 14, _hy, false);
        draw_set_color(make_color_rgb(195, 130, 45));
        draw_roundrect(_hx - 12, _hy - 38, _hx + 12, _hy - 30, false);
        draw_set_color(make_color_rgb(255, 250, 220));
        draw_ellipse(_hx - 7, _hy - 22, _hx + 7, _hy - 8, false);
        
        // Frasco de Especias Verdes
        var _sbx = 180, _sby = _ksy1;
        draw_set_color(make_color_rgb(120, 180, 100));
        draw_roundrect(_sbx - 9, _sby - 32, _sbx + 9, _sby, false);
        draw_set_color(make_color_rgb(215, 205, 195));
        draw_roundrect(_sbx - 6, _sby - 40, _sbx + 6, _sby - 32, false);
        
        // 3.5 Riel de Utensilios de Cocina (Derecha: x: 520 a 660, y: 355 a 363)
        var _rx1 = 520, _ry1 = 355, _rx2 = 660, _ry2 = 363;
        draw_set_color(make_color_rgb(185, 190, 195));
        draw_roundrect(_rx1, _ry1, _rx2, _ry2, false);
        draw_set_color(make_color_rgb(130, 135, 140));
        draw_roundrect(_rx1, _ry1, _rx2, _ry2, true);
        
        // Cuchara de madera
        draw_line_width(545, _ry2, 545, _ry2 + 8, 2);
        draw_set_color(make_color_rgb(205, 145, 85));
        draw_line_width(545, _ry2 + 8, 545, _ry2 + 48, 4);
        draw_ellipse(540, _ry2 + 44, 550, _ry2 + 60, false);
        
        // Batidor de varillas
        draw_set_color(make_color_rgb(130, 135, 140));
        draw_line_width(590, _ry2, 590, _ry2 + 8, 2);
        draw_line_width(590, _ry2 + 8, 590, _ry2 + 30, 3);
        draw_ellipse(583, _ry2 + 28, 597, _ry2 + 58, true);
        
        // Sartén de cocina
        draw_set_color(make_color_rgb(130, 135, 140));
        draw_line_width(635, _ry2, 635, _ry2 + 8, 2);
        draw_set_color(make_color_rgb(60, 60, 65));
        draw_line_width(635, _ry2 + 8, 635, _ry2 + 32, 3);
        draw_set_color(make_color_rgb(55, 55, 60));
        draw_ellipse(620, _ry2 + 32, 650, _ry2 + 62, false);
        draw_set_color(make_color_rgb(35, 35, 40));
        draw_ellipse(620, _ry2 + 32, 650, _ry2 + 62, true);
        
        // 3.6 Zócalo cerámico terracota
        draw_set_color(make_color_rgb(155, 110, 75));
        draw_rectangle(0, _baseboard_top, room_width, _floor_y, false);
        draw_set_color(make_color_rgb(195, 145, 105));
        draw_rectangle(0, _baseboard_top, room_width, _baseboard_top + 5, false);
        draw_set_color(make_color_rgb(95, 65, 40));
        draw_line_width(0, _floor_y, room_width, _floor_y, 2);
        
        // 3.7 Suelo de baldosas de cocina
        draw_set_color(make_color_rgb(225, 195, 160));
        draw_rectangle(0, _floor_y, room_width, room_height, false);
        
        var _kts = 56;
        for (var _ky = _floor_y; _ky < room_height; _ky += _kts) {
            for (var _kx = 0; _kx < room_width; _kx += _kts) {
                var _kcol = (((_kx div _kts) + (_ky div _kts)) % 2 == 0) ? make_color_rgb(235, 210, 180) : make_color_rgb(215, 175, 140);
                draw_set_color(_kcol);
                draw_rectangle(_kx, _ky, _kx + _kts, _ky + _kts, false);
                draw_set_color(make_color_rgb(190, 155, 120));
                draw_rectangle(_kx, _ky, _kx + _kts, _ky + _kts, true);
                
                // Brillo especular sutil en algunas baldosas
                if (((_kx div _kts) * 7 + (_ky div _kts) * 13) % 6 == 0) {
                    draw_set_alpha(0.4);
                    draw_set_color(c_white);
                    draw_ellipse(_kx + 8, _ky + 8, _kx + 16, _ky + 16, false);
                    draw_set_alpha(1.0);
                }
            }
        }
        break;

    // ========================================================
    // 4. BAÑO / BATHROOM (rm_bano)
    // ========================================================
    case rm_bano:
        // 4.1 Pared con azulejos aguamarina frescos
        var _bw_c1 = make_color_rgb(210, 240, 248);
        var _bw_c2 = make_color_rgb(185, 230, 242);
        draw_rectangle_color(0, 0, room_width, _baseboard_top, _bw_c1, _bw_c1, _bw_c2, _bw_c2, false);
        
        var _bts = 48;
        var _bline = make_color_rgb(170, 215, 228);
        for (var _by = 0; _by < _baseboard_top; _by += _bts) {
            draw_set_color(_bline);
            draw_line_width(0, _by, room_width, _by, 1.5);
            for (var _bx = 0; _bx < room_width; _bx += _bts) {
                draw_line_width(_bx, _by, _bx, min(_baseboard_top, _by + _bts), 1.5);
                
                // Destello brillante en intersecciones seleccionadas
                if ((_bx * 3 + _by * 7) % 192 == 0) {
                    draw_set_color(c_white);
                    draw_line_width(_bx - 5, _by, _bx + 5, _by, 1.5);
                    draw_line_width(_bx, _by - 5, _bx, _by + 5, 1.5);
                    draw_set_color(_bline);
                }
            }
        }
        
        // 4.2 Cenefa Marina en Mosaico (y: 480 a 516)
        var _mb_y1 = 480, _mb_y2 = 516;
        draw_set_color(make_color_rgb(45, 135, 185)); // Azul marino
        draw_rectangle(0, _mb_y1, room_width, _mb_y2, false);
        draw_set_color(make_color_rgb(25, 95, 140));
        draw_line_width(0, _mb_y1, room_width, _mb_y1, 2);
        draw_line_width(0, _mb_y2, room_width, _mb_y2, 2);
        
        for (var _mx = 0; _mx < room_width; _mx += 24) {
            draw_set_color(make_color_rgb(120, 225, 220));
            draw_rectangle(_mx, _mb_y1 + 4, _mx + 12, _mb_y1 + 16, false);
            draw_set_color(c_white);
            draw_rectangle(_mx + 12, _mb_y1 + 20, _mx + 24, _mb_y2 - 4, false);
        }
        
        // 4.3 Espejo de Baño Ovalado con Reflejo Especular (Centro: x: 360, y: 310)
        var _bmx1 = 280, _bmy1 = 230, _bmx2 = 440, _bmy2 = 390;
        draw_set_alpha(0.25);
        draw_set_color(c_black);
        draw_ellipse(_bmx1 + 4, _bmy1 + 6, _bmx2 + 4, _bmy2 + 6, false);
        draw_set_alpha(1.0);
        
        // Marco blanco cromado
        draw_set_color(c_white);
        draw_ellipse(_bmx1, _bmy1, _bmx2, _bmy2, false);
        draw_set_color(make_color_rgb(175, 215, 225));
        draw_ellipse(_bmx1, _bmy1, _bmx2, _bmy2, true);
        
        // Cristal de espejo
        draw_set_color(make_color_rgb(215, 242, 250));
        draw_ellipse(_bmx1 + 6, _bmy1 + 6, _bmx2 - 6, _bmy2 - 6, false);
        
        // Destello diagonal realista en el cristal
        draw_set_alpha(0.5);
        draw_set_color(c_white);
        draw_triangle(_bmx1 + 45, _bmy1 + 15, _bmx1 + 75, _bmy1 + 12, _bmx1 + 25, _bmy2 - 20, false);
        draw_triangle(_bmx1 + 75, _bmy1 + 12, _bmx1 + 25, _bmy2 - 20, _bmx1 + 5, _bmy2 - 15, false);
        
        draw_set_alpha(0.3);
        draw_triangle(_bmx1 + 85, _bmy1 + 12, _bmx1 + 98, _bmy1 + 12, _bmx1 + 50, _bmy2 - 25, false);
        draw_triangle(_bmx1 + 98, _bmy1 + 12, _bmx1 + 50, _bmy2 - 25, _bmx1 + 38, _bmy2 - 24, false);
        draw_set_alpha(1.0);
        
        // 4.4 Toallero con Toalla Doblada (Derecha: x: 535 a 655, y: 335 a 435)
        var _btx1 = 535, _bty1 = 335, _btx2 = 655, _bty2 = 345;
        draw_set_color(make_color_rgb(210, 220, 225));
        draw_roundrect(_btx1, _bty1, _btx2, _bty2, false);
        draw_set_color(make_color_rgb(150, 160, 165));
        draw_roundrect(_btx1, _bty1, _btx2, _bty2, true);
        draw_circle(_btx1, (_bty1 + _bty2) * 0.5, 6, false);
        draw_circle(_btx2, (_bty1 + _bty2) * 0.5, 6, false);
        
        // Toalla de felpa amarilla
        var _tow_x1 = 555, _tow_y1 = 340, _tow_x2 = 635, _tow_y2 = 435;
        draw_set_alpha(0.25);
        draw_set_color(c_black);
        draw_roundrect(_tow_x1 + 2, _tow_y1 + 3, _tow_x2 + 2, _tow_y2 + 3, false);
        draw_set_alpha(1.0);
        
        draw_set_color(make_color_rgb(255, 215, 80));
        draw_roundrect(_tow_x1, _tow_y1, _tow_x2, _tow_y2, false);
        draw_set_color(make_color_rgb(225, 175, 40));
        draw_roundrect(_tow_x1, _tow_y1, _tow_x2, _tow_y2, true);
        draw_line_width(_tow_x1 + 8, _tow_y2 - 14, _tow_x2 - 8, _tow_y2 - 14, 2);
        draw_line_width(_tow_x1 + 8, _tow_y2 - 8, _tow_x2 - 8, _tow_y2 - 8, 2);
        
        // 4.5 Burbujas decorativas flotando en el aire
        for (var _bi = 0; _bi < array_length(bath_bubbles); _bi++) {
            var _bb = bath_bubbles[_bi];
            draw_set_alpha(0.25);
            draw_set_color(c_white);
            draw_circle(_bb.x, _bb.y, _bb.r, false);
            draw_set_alpha(0.65);
            draw_circle(_bb.x, _bb.y, _bb.r, true);
            // Destello de la burbuja
            draw_circle(_bb.x - _bb.r * 0.35, _bb.y - _bb.r * 0.35, _bb.r * 0.25, false);
        }
        draw_set_alpha(1.0);
        
        // 4.6 Zócalo blanco sanitario impermeable
        draw_set_color(make_color_rgb(195, 225, 235));
        draw_rectangle(0, _baseboard_top, room_width, _floor_y, false);
        draw_set_color(make_color_rgb(235, 250, 255));
        draw_rectangle(0, _baseboard_top, room_width, _baseboard_top + 5, false);
        draw_set_color(make_color_rgb(150, 190, 205));
        draw_line_width(0, _floor_y, room_width, _floor_y, 2);
        
        // 4.7 Suelo de baldosas cerámicas brillantes de baño
        draw_set_color(make_color_rgb(205, 238, 245));
        draw_rectangle(0, _floor_y, room_width, room_height, false);
        
        var _bfts = 60;
        for (var _bfy = _floor_y; _bfy < room_height; _bfy += _bfts) {
            for (var _bfx = 0; _bfx < room_width; _bfx += _bfts) {
                var _bfcol = (((_bfx div _bfts) + (_bfy div _bfts)) % 2 == 0) ? make_color_rgb(215, 242, 248) : make_color_rgb(195, 232, 240);
                draw_set_color(_bfcol);
                draw_rectangle(_bfx, _bfy, _bfx + _bfts, _bfy + _bfts, false);
                draw_set_color(make_color_rgb(170, 215, 225));
                draw_rectangle(_bfx, _bfy, _bfx + _bfts, _bfy + _bfts, true);
                
                // Brillo especular en esquina superior izquierda
                draw_set_alpha(0.35);
                draw_set_color(c_white);
                draw_triangle(_bfx + 6, _bfy + 6, _bfx + 18, _bfy + 6, _bfx + 6, _bfy + 18, false);
                draw_set_alpha(1.0);
            }
        }
        break;
}

// Reset de configuraciones de dibujo
draw_set_color(c_white);
draw_set_alpha(1.0);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
