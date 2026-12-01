/// @desc Inicialización del Fondo Decorativo de las Habitaciones (Sala, Dormitorio, Cocina, Baño)
depth = 500; // Se dibuja detrás de todas las demás instancias
anim_t = 0;

// Burbujas ambientales para el baño (flotan suavemente en el fondo)
bath_bubbles = [
    { x: 110, y: 310, r: 16, spd: 0.45, seed: 10 },
    { x: 175, y: 420, r: 12, spd: 0.35, seed: 25 },
    { x: 505, y: 290, r: 15, spd: 0.40, seed: 40 },
    { x: 230, y: 530, r: 14, spd: 0.50, seed: 65 },
    { x: 625, y: 490, r: 18, spd: 0.38, seed: 80 }
];
