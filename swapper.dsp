import("stdfaust.lib");

freq = hslider("freq", 440, 20, 2000, 0.1);
gain = hslider("gain", 0.5, 0, 1, 0.01);
chunk = hslider("chunk_size", 4, 1, 256, 1);

swapper(x) = select2(useDelayed, de.delay(768, 3*n, x), de.delay(768, n, x))
with {
    n = int(chunk);
    pos = ba.time % (2 * n);
    useDelayed = pos >= n;  // second half of pair -> older chunk
};

process = os.osc(freq) * gain : swapper;