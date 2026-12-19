package ll;

import com.honeyspace.sdk.NaviMode;

/* JADX INFO: loaded from: classes2.dex */
public abstract /* synthetic */ class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f17280a;

    static {
        int[] iArr = new int[NaviMode.values().length];
        try {
            iArr[NaviMode.NO_BUTTON.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr[NaviMode.S_GESTURE.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        f17280a = iArr;
    }
}
