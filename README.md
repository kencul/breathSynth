# Breath Generator

![Breath Generator GUI](gui.webp)

A procedural breath sound synthesizer built with [Csound](https://csound.com/) and [Cabbage](https://cabbageaudio.com/). Runs as a standalone application or VST/AU plugin.

Rather than using recorded samples, this instrument synthesizes breath sounds from first principles: white noise shaped by a formant-based resonance bank and a dynamic low-pass filter envelope. The result is a fully parameterizable breath sound that can be tuned to match different voice types and breath characters.

This project was developed as academic research (MU610A). See the [case study](https://www.kenmusic.net/projects/breath-synth) for the full research methodology and development process.

---

## How It Works

Breath sounds lack a fundamental pitch, so white noise serves as the source signal. The noise is then shaped by two stages:

1. **Formant bank**: Six parallel resonance filters (`reson`) amplify the characteristic frequency peaks found in real breath spectra. Each filter's center frequency, bandwidth, and gain are derived from spectral analysis of reference breath recordings.

2. **Filter envelope**: A Butterworth low-pass filter sweeps from a low cutoff to a higher cutoff over the breath's attack, then back down on release. This mimics the natural opening and brightening of a real inhale/exhale.

A high-pass filter at 110 Hz removes sub-bass content that is inaudible and unnecessary in vocal contexts.

Signal chain:
```
White Noise → HP @ 110 Hz → 6x Reson Filters → Summed Mix → Dynamic LP Filter → Stereo Out
```

---

## Controls

### Amp Envelope
| Parameter | Description |
|-----------|-------------|
| Attack    | Time (seconds) to reach full amplitude |
| Sustain   | Hold time at full amplitude before release |
| Level     | Peak amplitude (0–1) |
| Release   | Fade-out time |

### Filter Envelope
| Parameter  | Description |
|------------|-------------|
| Attack     | Time for the low-pass cutoff to sweep from Start Freq to End Freq |
| Release    | Time for the cutoff to return to Start Freq |
| Start Freq | Initial low-pass cutoff frequency (Hz) |
| End Freq   | Peak low-pass cutoff frequency (Hz) at the breath's loudest point |

### Formants (×6)
Each of the six formant bands has three controls:

| Parameter | Description |
|-----------|-------------|
| Freq      | Center frequency of the resonance peak (Hz) |
| BW        | Bandwidth of the peak; narrower values produce a sharper resonance |
| Gain      | Relative level of this formant in dB (f1 is always reference at 0 dB) |

### Preset
Save and recall complete parameter states. Use the dropdown to load a preset, and the **Save**/**Remove** buttons to manage your own.

---

## Included Presets

| Preset          | Description |
|-----------------|-------------|
| `femaleBreath`  | A soft, sustained female inhale derived from spectral analysis of a reference recording |
| `femaleGasp`    | A short, sharp gasp using the femaleBreath formant table with compressed envelopes |
| `maleBreath`    | A heavier male inhale with lower formant center frequencies |
| `maleBreathTest`| An experimental male breath variation |

---

## Requirements

- [Cabbage](https://cabbageaudio.com/) (free), version 2.x or later

Cabbage bundles its own Csound runtime; no separate Csound installation is required.

---

## Usage

### Standalone
1. Open Cabbage.
2. File → Open → select `breathGen.csd`.
3. Click **Play** in the Cabbage toolbar.
4. Click any key on the on-screen MIDI keyboard (or send MIDI from an external device) to trigger a breath.

### As a Plugin (VST/AU)
1. Open `breathGen.csd` in Cabbage.
2. File → Export → **Export as Plugin** (VST/AU).
3. Place the exported plugin file in your DAW's plugin folder and scan for new plugins.
4. Load the plugin on a MIDI track and trigger it with MIDI notes.

> Any MIDI note triggers a breath. Pitch is ignored, as breath sounds have no fundamental frequency.

---

## Files

| File | Description |
|------|-------------|
| `breathGen.csd` | Cabbage/Csound instrument (UI definition and DSP code) |
| `breathGen.snaps` | Preset snapshots in JSON format |

---

## Background

Synthetic vocals have long struggled with a simple problem: they never need to breathe. Breath sounds are a critical phrasing cue that listeners subconsciously expect, and their absence makes synthetic performances feel robotic.

This instrument addresses that gap by applying the formant synthesis technique used in vowel synthesis to breath sounds. Reference recordings were analyzed in *Sonic Visualiser* to identify resonant frequency peaks, bandwidth, and gain for each peak. Those values were then encoded as controllable formant parameters, allowing any breath character to be dialed in without modifying code.

See the [case study](https://www.kenmusic.net/projects/breath-synth) for the full research methodology, DSP experimentation process, and spectral analysis comparisons.

---

## Author

Ken Kobayashi

---

## License

[MIT](LICENSE)
