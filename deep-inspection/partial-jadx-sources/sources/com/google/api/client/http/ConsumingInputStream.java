package com.google.api.client.http;

import com.honeyspace.transition.data.AppTransitionParams;
import java.io.FilterInputStream;
import java.io.InputStream;
import r7.g;

/* JADX INFO: loaded from: classes.dex */
final class ConsumingInputStream extends FilterInputStream {
    private boolean closed;

    public ConsumingInputStream(InputStream inputStream) {
        super(inputStream);
        this.closed = false;
    }

    @Override // java.io.FilterInputStream, java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        if (this.closed || ((FilterInputStream) this).in == null) {
            return;
        }
        try {
            int i6 = g.f21329a;
            while (read(new byte[AppTransitionParams.TransitionParams.FLAG_CROP]) != -1) {
            }
            ((FilterInputStream) this).in.close();
        } finally {
            this.closed = true;
        }
    }
}
