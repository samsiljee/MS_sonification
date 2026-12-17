# MS_sonification
A project to sonify mass spectrometry for proteomics data

Data sonification is not a new thing, however I find that some projects on data sonification take a simple vector or two and map them to MIDI values which are subsequently sent to a synthesiser.

I would like to synthesise sound which is more respectful towards the underlying data, in my case mass spectrometry (MS) data for proteomics experiments.

The Fourier theorem states that more complex waveforms can be built up of simpler periodic waveforms, and I noticed that the m/z values in MS data helpfully fall in the audible range (if converted to Hz).

Hence, this project takes individual spectra, and maps the m/z value to Hz and the intensity to amplitude. This generates a sine wave for every peak which are then overlaid to produce a tone for the spectrum.

I would like to extend this project so that an entire MS run can be sonified using the tones of the individual spectra.

## Things to try out
- Using a dedicated package to reverse fourier transform, this will probably be faster
- Formulate as a stand-alone program, like a synthesiser plugin almost
- Generate tones from publicly available metabolite spectra
- Ability to sum synthesis from different wave forms, perhaps even subtraction, or other mathematical operations
- Add support for phase input of some kind, could also be used to remove the transient at the start of the tone
- Ability to break up the tone sonification in time chunks, this is to support crashing on long tone generation, and for exploring sounds say 1 hour in to the tone
- Harmonic tone synthesis method: take the tallest peak as the root, then have each peak with higher m/z sequentially as the overtones, lower m/z as "undertones"? Do this with a sequence of 2^x with x as whole numbers or fractions, with 1 landing on the tallest peak - can also specify a root frequency, or take the root from m/z of tallest peak
      1. Take rank of m/z values
      2. Divide by rank of tallest peak
      3. run 2 ^ divided rank
      4. Multiply by root frequency
      5. Run rest of tone generation
