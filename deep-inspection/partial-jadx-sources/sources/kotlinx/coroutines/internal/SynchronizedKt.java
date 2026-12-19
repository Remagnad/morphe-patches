package kotlinx.coroutines.internal;

import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class SynchronizedKt {
    public static /* synthetic */ void SynchronizedObject$annotations() {
    }

    /* JADX INFO: renamed from: synchronized, reason: not valid java name */
    public static final <T> T m260synchronized(Object obj, a aVar) {
        T t10;
        synchronized (obj) {
            t10 = (T) aVar.mo181invoke();
        }
        return t10;
    }
}
