package j8;

import com.honeyspace.common.di.HoneySpaceType;

/* JADX INFO: loaded from: classes.dex */
public abstract /* synthetic */ class n0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f15047a;

    static {
        int[] iArr = new int[HoneySpaceType.values().length];
        try {
            iArr[HoneySpaceType.ONE_UI_HOME_SPACE.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr[HoneySpaceType.HOME_ONLY_SPACE.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        try {
            iArr[HoneySpaceType.EASY_SPACE.ordinal()] = 3;
        } catch (NoSuchFieldError unused3) {
        }
        f15047a = iArr;
    }
}
