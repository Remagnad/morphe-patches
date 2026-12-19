package com.google.api.client.util;

import java.io.ByteArrayOutputStream;
import java.text.NumberFormat;
import java.util.logging.Level;
import java.util.logging.Logger;

/* JADX INFO: loaded from: classes.dex */
public class LoggingByteArrayOutputStream extends ByteArrayOutputStream {
    private int bytesWritten;
    private boolean closed;
    private final Logger logger;
    private final Level loggingLevel;
    private final int maximumBytesToLog;

    public LoggingByteArrayOutputStream(Logger logger, Level level, int i6) {
        this.logger = (Logger) Preconditions.checkNotNull(logger);
        this.loggingLevel = (Level) Preconditions.checkNotNull(level);
        Preconditions.checkArgument(i6 >= 0);
        this.maximumBytesToLog = i6;
    }

    private static void appendBytes(StringBuilder sb2, int i6) {
        if (i6 == 1) {
            sb2.append("1 byte");
        } else {
            sb2.append(NumberFormat.getInstance().format(i6));
            sb2.append(" bytes");
        }
    }

    @Override // java.io.ByteArrayOutputStream, java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
    public synchronized void close() {
        if (!this.closed) {
            if (this.bytesWritten != 0) {
                StringBuilder sb2 = new StringBuilder();
                sb2.append("Total: ");
                appendBytes(sb2, this.bytesWritten);
                int i6 = ((ByteArrayOutputStream) this).count;
                if (i6 != 0 && i6 < this.bytesWritten) {
                    sb2.append(" (logging first ");
                    appendBytes(sb2, ((ByteArrayOutputStream) this).count);
                    sb2.append(")");
                }
                this.logger.config(sb2.toString());
                if (((ByteArrayOutputStream) this).count != 0) {
                    this.logger.log(this.loggingLevel, toString("UTF-8").replaceAll("[\\x00-\\x09\\x0B\\x0C\\x0E-\\x1F\\x7F]", " "));
                }
            }
            this.closed = true;
        }
    }

    public final synchronized int getBytesWritten() {
        return this.bytesWritten;
    }

    public final int getMaximumBytesToLog() {
        return this.maximumBytesToLog;
    }

    @Override // java.io.ByteArrayOutputStream, java.io.OutputStream
    public synchronized void write(int i6) {
        Preconditions.checkArgument(!this.closed);
        this.bytesWritten++;
        if (((ByteArrayOutputStream) this).count < this.maximumBytesToLog) {
            super.write(i6);
        }
    }

    @Override // java.io.ByteArrayOutputStream, java.io.OutputStream
    public synchronized void write(byte[] bArr, int i6, int i10) {
        Preconditions.checkArgument(!this.closed);
        this.bytesWritten += i10;
        int i11 = ((ByteArrayOutputStream) this).count;
        int i12 = this.maximumBytesToLog;
        if (i11 < i12) {
            int i13 = i11 + i10;
            if (i13 > i12) {
                i10 += i12 - i13;
            }
            super.write(bArr, i6, i10);
        }
    }
}
