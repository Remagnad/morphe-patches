package i8;

import com.honeyspace.sdk.BackgroundManager;

/* JADX INFO: loaded from: classes.dex */
public abstract /* synthetic */ class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f14119a;

    static {
        int[] iArr = new int[BackgroundManager.PropertyType.values().length];
        try {
            iArr[BackgroundManager.PropertyType.WALLPAPER_BLUR.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr[BackgroundManager.PropertyType.DIM.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        f14119a = iArr;
    }
}
