package com.google.api.client.testing.util;

import com.google.api.client.util.BackOff;
import com.google.api.client.util.Preconditions;

/* JADX INFO: loaded from: classes.dex */
public class MockBackOff implements BackOff {
    private long backOffMillis;
    private int maxTries = 10;
    private int numTries;

    public final int getMaxTries() {
        return this.maxTries;
    }

    public final int getNumberOfTries() {
        return this.numTries;
    }

    @Override // com.google.api.client.util.BackOff
    public long nextBackOffMillis() {
        int i6 = this.numTries;
        if (i6 < this.maxTries) {
            long j10 = this.backOffMillis;
            if (j10 != -1) {
                this.numTries = i6 + 1;
                return j10;
            }
        }
        return -1L;
    }

    @Override // com.google.api.client.util.BackOff
    public void reset() {
        this.numTries = 0;
    }

    public MockBackOff setBackOffMillis(long j10) {
        Preconditions.checkArgument(j10 == -1 || j10 >= 0);
        this.backOffMillis = j10;
        return this;
    }

    public MockBackOff setMaxTries(int i6) {
        Preconditions.checkArgument(i6 >= 0);
        this.maxTries = i6;
        return this;
    }
}
