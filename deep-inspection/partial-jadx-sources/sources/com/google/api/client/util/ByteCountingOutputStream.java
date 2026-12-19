package com.google.api.client.util;

import java.io.OutputStream;

/* JADX INFO: loaded from: classes.dex */
final class ByteCountingOutputStream extends OutputStream {
    long count;

    @Override // java.io.OutputStream
    public void write(byte[] bArr, int i6, int i10) {
        this.count += (long) i10;
    }

    @Override // java.io.OutputStream
    public void write(int i6) {
        this.count++;
    }
}
