/// @desc Animación de elementos del fondo (reloj, burbujas, efectos sutiles)
anim_t += 1;

// Flotación de burbujas decorativas en el baño
if (room == rm_bano) {
    for (var _i = 0; _i < array_length(bath_bubbles); _i++) {
        var _b = bath_bubbles[_i];
        _b.y -= _b.spd;
        _b.x += dsin(anim_t * 2 + _b.seed * 15) * 0.4;
        if (_b.y < 210) {
            _b.y = 690;
            _b.x = 80 + irandom(560);
        }
    }
}
