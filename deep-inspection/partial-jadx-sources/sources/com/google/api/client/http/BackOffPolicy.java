package com.google.api.client.http;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public interface BackOffPolicy {
    public static final long STOP = -1;

    long getNextBackOffMillis();

    boolean isBackOffRequired(int i6);

    void reset();
}
