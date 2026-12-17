# Script to test out computation time for different segment lengths
# Sam Siljee
# 19th November 2026

# Libraries
library(tuneR) # Audio processing
library(mzR) # MS data handling
library(dplyr) # Data manipulation

# Source functions
source("functions.R")

# Set some variables
sample_rate <- 44100

# Load test spectrum
test_spectrum <- read.csv("test_spectra/spectrum_2.csv")

# Loop through with increasing length of time for segments
segment_duration <- 1

# Initialise dataframe for segment and computation times
duration_dat <- data.frame(
  segment_duration = numeric(),
  computation_time = numeric()
)

for (i in 1:6) {
  # Set start time
  start_time <- Sys.time()
  
  # Make tone
  tone <- advanced_spectrum_to_tone(
    spectrum = test_spectrum,
    segment_duration = segment_duration,
    duration = 32,
    waveform = "sine"
  )
  
  # Save as audio clip
  writeWave(tone, file = paste0("Segment_testing/", segment_duration, "s_segments.wav"))
  
  # Add to dataframe
  duration_dat <- rbind(
    duration_dat,
    data.frame(
      segment_duration = segment_duration,
      computation_time = as.numeric(Sys.time() - start_time)
    )
  )
  
  # Increment segment duration
  segment_duration <- segment_duration * 2
}

# Write timing data
write.csv(duration_dat, file = "Segment_testing/spectrum_2_duration_data.csv", row.names = FALSE)
