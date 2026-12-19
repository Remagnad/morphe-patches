package r8;

import com.honeyspace.sdk.HoneyScreen;

/* JADX INFO: loaded from: classes.dex */
public abstract /* synthetic */ class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f21341a;

    static {
        int[] iArr = new int[HoneyScreen.Name.values().length];
        try {
            iArr[HoneyScreen.Name.HOME.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr[HoneyScreen.Name.APPS.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        f21341a = iArr;
    }
}
