package com.google.api.client.util;

import com.honeyspace.common.performance.FrameChecker;

/* JADX INFO: loaded from: classes.dex */
public class ExponentialBackOff implements BackOff {
    public static final int DEFAULT_INITIAL_INTERVAL_MILLIS = 500;
    public static final int DEFAULT_MAX_ELAPSED_TIME_MILLIS = 900000;
    public static final int DEFAULT_MAX_INTERVAL_MILLIS = 60000;
    public static final double DEFAULT_MULTIPLIER = 1.5d;
    public static final double DEFAULT_RANDOMIZATION_FACTOR = 0.5d;
    private int currentIntervalMillis;
    private final int initialIntervalMillis;
    private final int maxElapsedTimeMillis;
    private final int maxIntervalMillis;
    private final double multiplier;
    private final NanoClock nanoClock;
    private final double randomizationFactor;
    long startTimeNanos;

    public static class Builder {
        int initialIntervalMillis = 500;
        double randomizationFactor = 0.5d;
        double multiplier = 1.5d;
        int maxIntervalMillis = 60000;
        int maxElapsedTimeMillis = 900000;
        NanoClock nanoClock = NanoClock.SYSTEM;

        public ExponentialBackOff build() {
            return new ExponentialBackOff(this);
        }

        public final int getInitialIntervalMillis() {
            return this.initialIntervalMillis;
        }

        public final int getMaxElapsedTimeMillis() {
            return this.maxElapsedTimeMillis;
        }

        public final int getMaxIntervalMillis() {
            return this.maxIntervalMillis;
        }

        public final double getMultiplier() {
            return this.multiplier;
        }

        public final NanoClock getNanoClock() {
            return this.nanoClock;
        }

        public final double getRandomizationFactor() {
            return this.randomizationFactor;
        }

        public Builder setInitialIntervalMillis(int i6) {
            this.initialIntervalMillis = i6;
            return this;
        }

        public Builder setMaxElapsedTimeMillis(int i6) {
            this.maxElapsedTimeMillis = i6;
            return this;
        }

        public Builder setMaxIntervalMillis(int i6) {
            this.maxIntervalMillis = i6;
            return this;
        }

        public Builder setMultiplier(double d3) {
            this.multiplier = d3;
            return this;
        }

        public Builder setNanoClock(NanoClock nanoClock) {
            this.nanoClock = (NanoClock) Preconditions.checkNotNull(nanoClock);
            return this;
        }

        public Builder setRandomizationFactor(double d3) {
            this.randomizationFactor = d3;
            return this;
        }
    }

    public ExponentialBackOff() {
        this(new Builder());
    }

    public static int getRandomValueFromInterval(double d3, double d5, int i6) {
        double d10 = i6;
        double d11 = d3 * d10;
        double d12 = d10 - d11;
        return (int) (((((d10 + d11) - d12) + 1.0d) * d5) + d12);
    }

    private void incrementCurrentInterval() {
        int i6 = this.currentIntervalMillis;
        double d3 = i6;
        int i10 = this.maxIntervalMillis;
        double d5 = this.multiplier;
        if (d3 >= ((double) i10) / d5) {
            this.currentIntervalMillis = i10;
        } else {
            this.currentIntervalMillis = (int) (((double) i6) * d5);
        }
    }

    public final int getCurrentIntervalMillis() {
        return this.currentIntervalMillis;
    }

    public final long getElapsedTimeMillis() {
        return (this.nanoClock.nanoTime() - this.startTimeNanos) / FrameChecker.TIME_CONVERT_MS_TO_NS;
    }

    public final int getInitialIntervalMillis() {
        return this.initialIntervalMillis;
    }

    public final int getMaxElapsedTimeMillis() {
        return this.maxElapsedTimeMillis;
    }

    public final int getMaxIntervalMillis() {
        return this.maxIntervalMillis;
    }

    public final double getMultiplier() {
        return this.multiplier;
    }

    public final double getRandomizationFactor() {
        return this.randomizationFactor;
    }

    @Override // com.google.api.client.util.BackOff
    public long nextBackOffMillis() {
        if (getElapsedTimeMillis() > this.maxElapsedTimeMillis) {
            return -1L;
        }
        int randomValueFromInterval = getRandomValueFromInterval(this.randomizationFactor, Math.random(), this.currentIntervalMillis);
        incrementCurrentInterval();
        return randomValueFromInterval;
    }

    @Override // com.google.api.client.util.BackOff
    public final void reset() {
        this.currentIntervalMillis = this.initialIntervalMillis;
        this.startTimeNanos = this.nanoClock.nanoTime();
    }

    public ExponentialBackOff(Builder builder) {
        int i6 = builder.initialIntervalMillis;
        this.initialIntervalMillis = i6;
        double d3 = builder.randomizationFactor;
        this.randomizationFactor = d3;
        double d5 = builder.multiplier;
        this.multiplier = d5;
        int i10 = builder.maxIntervalMillis;
        this.maxIntervalMillis = i10;
        int i11 = builder.maxElapsedTimeMillis;
        this.maxElapsedTimeMillis = i11;
        this.nanoClock = builder.nanoClock;
        Preconditions.checkArgument(i6 > 0);
        Preconditions.checkArgument(0.0d <= d3 && d3 < 1.0d);
        Preconditions.checkArgument(d5 >= 1.0d);
        Preconditions.checkArgument(i10 >= i6);
        Preconditions.checkArgument(i11 > 0);
        reset();
    }
}
