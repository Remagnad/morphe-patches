package kotlinx.coroutines.flow;

import en.a;

/* JADX INFO: loaded from: classes2.dex */
public final class SharingStartedKt {
    /* JADX INFO: renamed from: WhileSubscribed-5qebJ5I, reason: not valid java name */
    public static final SharingStarted m236WhileSubscribed5qebJ5I(SharingStarted.Companion companion, long j10, long j11) {
        return new StartedWhileSubscribed(a.c(j10), a.c(j11));
    }

    /* JADX INFO: renamed from: WhileSubscribed-5qebJ5I$default, reason: not valid java name */
    public static SharingStarted m237WhileSubscribed5qebJ5I$default(SharingStarted.Companion companion, long j10, long j11, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            int i10 = a.f9906i;
            j10 = 0;
        }
        if ((i6 & 2) != 0) {
            int i11 = a.f9906i;
            j11 = a.f9904e;
        }
        return m236WhileSubscribed5qebJ5I(companion, j10, j11);
    }
}
