package kotlinx.coroutines.internal;

import mm.g;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
public final class FastServiceLoaderKt {
    private static final boolean ANDROID_DETECTED;

    static {
        Object objN;
        try {
            objN = Class.forName("android.os.Build");
        } catch (Throwable th2) {
            objN = a.n(th2);
        }
        ANDROID_DETECTED = !(objN instanceof g);
    }

    public static final boolean getANDROID_DETECTED() {
        return ANDROID_DETECTED;
    }
}
