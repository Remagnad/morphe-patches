package i8;

import com.honeyspace.sdk.BackgroundUtils;

/* JADX INFO: loaded from: classes.dex */
public abstract /* synthetic */ class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f14143a;

    static {
        int[] iArr = new int[BackgroundUtils.CustomBlurSetting.values().length];
        try {
            iArr[BackgroundUtils.CustomBlurSetting.DefaultSetting.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr[BackgroundUtils.CustomBlurSetting.FolderSetting.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        f14143a = iArr;
    }
}
