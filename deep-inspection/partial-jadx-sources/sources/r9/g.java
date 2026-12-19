package r9;

import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.transition.ContentsAnimation;

/* JADX INFO: loaded from: classes.dex */
public abstract /* synthetic */ class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f21400a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final /* synthetic */ int[] f21401b;

    static {
        int[] iArr = new int[ContentsAnimation.Type.values().length];
        try {
            iArr[ContentsAnimation.Type.AppLaunch.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr[ContentsAnimation.Type.AppClose.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        f21400a = iArr;
        int[] iArr2 = new int[HoneyScreen.Name.values().length];
        try {
            iArr2[HoneyScreen.Name.FINDER.ordinal()] = 1;
        } catch (NoSuchFieldError unused3) {
        }
        try {
            iArr2[HoneyScreen.Name.HOME.ordinal()] = 2;
        } catch (NoSuchFieldError unused4) {
        }
        try {
            iArr2[HoneyScreen.Name.APPS.ordinal()] = 3;
        } catch (NoSuchFieldError unused5) {
        }
        f21401b = iArr2;
    }
}
