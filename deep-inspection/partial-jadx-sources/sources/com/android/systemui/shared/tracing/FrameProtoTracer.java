package com.android.systemui.shared.tracing;

import android.os.Trace;
import android.util.Log;
import android.view.Choreographer;
import com.android.internal.util.TraceBuffer;
import java.io.File;
import java.io.IOException;
import java.io.OutputStream;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Queue;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes.dex */
public class FrameProtoTracer<P, S extends P, T extends P, R> implements Choreographer.FrameCallback {
    private static final int BUFFER_CAPACITY = 1048576;
    private static final String TAG = "FrameProtoTracer";
    private final TraceBuffer<P, S, T> mBuffer;
    private Choreographer mChoreographer;
    private volatile boolean mEnabled;
    private boolean mFrameScheduled;
    private final ProtoTraceParams<P, S, T, R> mParams;
    private final TraceBuffer.ProtoProvider<P, S, T> mProvider;
    private final File mTraceFile;
    private final Object mLock = new Object();
    private final Queue<T> mPool = new ArrayDeque();
    private final ArrayList<ProtoTraceable<R>> mTraceables = new ArrayList<>();
    private final ArrayList<ProtoTraceable<R>> mTmpTraceables = new ArrayList<>();

    public interface ProtoTraceParams<P, S, T, R> {
        S getEncapsulatingTraceProto();

        byte[] getProtoBytes(P p10);

        int getProtoSize(P p10);

        File getTraceFile();

        byte[] serializeEncapsulatingProto(S s10, Queue<T> queue);

        T updateBufferProto(T t10, ArrayList<ProtoTraceable<R>> arrayList);
    }

    public FrameProtoTracer(ProtoTraceParams<P, S, T, R> protoTraceParams) {
        TraceBuffer.ProtoProvider<P, S, T> protoProvider = (TraceBuffer.ProtoProvider<P, S, T>) new TraceBuffer.ProtoProvider<P, S, T>() { // from class: com.android.systemui.shared.tracing.FrameProtoTracer.1
            public byte[] getBytes(P p10) {
                return FrameProtoTracer.this.mParams.getProtoBytes(p10);
            }

            public int getItemSize(P p10) {
                return FrameProtoTracer.this.mParams.getProtoSize(p10);
            }

            public void write(S s10, Queue<T> queue, OutputStream outputStream) throws IOException {
                outputStream.write(FrameProtoTracer.this.mParams.serializeEncapsulatingProto(s10, queue));
            }
        };
        this.mProvider = protoProvider;
        this.mParams = protoTraceParams;
        this.mBuffer = new TraceBuffer<>(1048576, protoProvider, new Consumer<T>() { // from class: com.android.systemui.shared.tracing.FrameProtoTracer.2
            @Override // java.util.function.Consumer
            public void accept(T t10) {
                FrameProtoTracer.this.onProtoDequeued(t10);
            }
        });
        this.mTraceFile = protoTraceParams.getTraceFile();
    }

    private void logState() {
        synchronized (this.mLock) {
            this.mTmpTraceables.addAll(this.mTraceables);
        }
        this.mBuffer.add(this.mParams.updateBufferProto(this.mPool.poll(), this.mTmpTraceables));
        this.mTmpTraceables.clear();
        this.mFrameScheduled = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onProtoDequeued(T t10) {
        this.mPool.add(t10);
    }

    private void writeToFile() {
        try {
            try {
                Trace.beginSection("ProtoTracer.writeToFile");
                this.mBuffer.writeTraceToFile(this.mTraceFile, this.mParams.getEncapsulatingTraceProto());
            } catch (IOException e3) {
                Log.e(TAG, "Unable to write buffer to file", e3);
            }
        } finally {
            Trace.endSection();
        }
    }

    public void add(ProtoTraceable<R> protoTraceable) {
        synchronized (this.mLock) {
            this.mTraceables.add(protoTraceable);
        }
    }

    @Override // android.view.Choreographer.FrameCallback
    public void doFrame(long j10) {
        logState();
    }

    public float getBufferUsagePct() {
        return this.mBuffer.getBufferSize() / 1048576.0f;
    }

    public boolean isEnabled() {
        return this.mEnabled;
    }

    public void remove(ProtoTraceable<R> protoTraceable) {
        synchronized (this.mLock) {
            this.mTraceables.remove(protoTraceable);
        }
    }

    public void scheduleFrameUpdate() {
        if (!this.mEnabled || this.mFrameScheduled) {
            return;
        }
        if (this.mChoreographer == null) {
            this.mChoreographer = Choreographer.getMainThreadInstance();
        }
        this.mChoreographer.postFrameCallback(this);
        this.mFrameScheduled = true;
    }

    public void start() {
        synchronized (this.mLock) {
            if (this.mEnabled) {
                return;
            }
            this.mBuffer.resetBuffer();
            this.mEnabled = true;
            logState();
        }
    }

    public void stop() {
        synchronized (this.mLock) {
            if (this.mEnabled) {
                this.mEnabled = false;
                writeToFile();
            }
        }
    }

    public void update() {
        if (this.mEnabled) {
            logState();
        }
    }
}
