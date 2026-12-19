package kotlinx.coroutines.internal;

import android.support.v4.media.e;

/* JADX INFO: loaded from: classes2.dex */
public final class LimitedDispatcherKt {
    public static final void checkParallelism(int i6) {
        if (!(i6 >= 1)) {
            throw new IllegalArgumentException(e.l("Expected positive parallelism level, but got ", i6).toString());
        }
    }
}
