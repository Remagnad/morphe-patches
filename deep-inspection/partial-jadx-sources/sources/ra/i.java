package ra;

import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.transition.ContentsAnimation;

/* JADX INFO: loaded from: classes2.dex */
public abstract /* synthetic */ class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f21509a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final /* synthetic */ int[] f21510b;

    static {
        int[] iArr = new int[HoneyScreen.Name.values().length];
        try {
            iArr[HoneyScreen.Name.FINDER.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr[HoneyScreen.Name.APPS.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        f21509a = iArr;
        int[] iArr2 = new int[ContentsAnimation.Type.values().length];
        try {
            iArr2[ContentsAnimation.Type.AppLaunch.ordinal()] = 1;
        } catch (NoSuchFieldError unused3) {
        }
        try {
            iArr2[ContentsAnimation.Type.AppClose.ordinal()] = 2;
        } catch (NoSuchFieldError unused4) {
        }
        f21510b = iArr2;
    }
}
