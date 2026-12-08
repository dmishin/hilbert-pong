# Hilbert Pong

A small 3D pong game played inside a cube, shown on screen through a Hilbert curve.

**Play it:** https://dmishin.github.io/vibeware/hilbert-pong/

## The idea

The game itself is ordinary: a ball bounces around inside a cube, and you move a bat on one face to keep it from escaping. There are a couple of blocks to hit and the occasional prize.

The odd part is the picture. The cube is 64×64×64 cells, and the screen is 512×512 pixels: the same number. Each cell is drawn at one pixel, chosen by following a 3D Hilbert curve through the cube and a 2D Hilbert curve across the screen: cell number *n* along the first curve lands on pixel number *n* along the second.

So you see everything, but scrambled. Nearby things mostly stay nearby, but the ball shows up as several clumps that jump around when it crosses certain planes. The question I wanted to answer is simple: can a person learn to play like this, without knowing what's going on?

I'd wanted to try this for a long time, and recent AI coding tools finally made it quick enough to just build it and see. Most of the code was written together with Claude.

## Playing

- **Arrows / WASD**: move the bat
- **R**: reveal the real 3D view (a cheat: revealed games get their own high score)
- **Space**: pause · **Esc**: end the game · **+ / −**: speed

On a phone, drag on the pad below the screen and use the buttons.

The "What is this?" page has a short animation showing how the cube is folded onto the screen.

## Running locally

There's nothing to build. Open `index.html` in a browser. The help page is `help.html`.

## License

MIT, see [LICENSE](LICENSE).
