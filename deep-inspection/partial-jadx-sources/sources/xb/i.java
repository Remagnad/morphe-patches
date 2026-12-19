package xb;

import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.transition.ContentsAnimation;

/* JADX INFO: loaded from: classes2.dex */
public abstract /* synthetic */ class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f25333a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final /* synthetic */ int[] f25334b;

    static {
        int[] iArr = new int[HoneyScreen.Name.values().length];
        try {
            iArr[HoneyScreen.Name.HOME.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        f25333a = iArr;
        int[] iArr2 = new int[ContentsAnimation.Type.values().length];
        try {
            iArr2[ContentsAnimation.Type.AppLaunch.ordinal()] = 1;
        } catch (NoSuchFieldError unused2) {
        }
        try {
            iArr2[ContentsAnimation.Type.AppClose.ordinal()] = 2;
        } catch (NoSuchFieldError unused3) {
        }
        try {
            iArr2[ContentsAnimation.Type.QuickSwitch.ordinal()] = 3;
        } catch (NoSuchFieldError unused4) {
        }
        f25334b = iArr2;
    }
}
