package xd;

import com.honeyspace.sdk.NaviMode;

/* JADX INFO: loaded from: classes2.dex */
public abstract /* synthetic */ class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f25426a;

    static {
        int[] iArr = new int[NaviMode.values().length];
        try {
            iArr[NaviMode.THREE_BUTTON.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr[NaviMode.NO_BUTTON.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        try {
            iArr[NaviMode.S_GESTURE.ordinal()] = 3;
        } catch (NoSuchFieldError unused3) {
        }
        f25426a = iArr;
    }
}
