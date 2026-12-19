package l8;

import com.honeyspace.sdk.HoneySystemController;

/* JADX INFO: loaded from: classes.dex */
public abstract /* synthetic */ class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f16748a;

    static {
        int[] iArr = new int[HoneySystemController.RunningTransition.values().length];
        try {
            iArr[HoneySystemController.RunningTransition.GESTURE.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr[HoneySystemController.RunningTransition.APP_LAUNCH.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        try {
            iArr[HoneySystemController.RunningTransition.TASK_LAUNCH.ordinal()] = 3;
        } catch (NoSuchFieldError unused3) {
        }
        try {
            iArr[HoneySystemController.RunningTransition.APP_CLOSE_BY_GESTURE.ordinal()] = 4;
        } catch (NoSuchFieldError unused4) {
        }
        try {
            iArr[HoneySystemController.RunningTransition.CONTENT.ordinal()] = 5;
        } catch (NoSuchFieldError unused5) {
        }
        f16748a = iArr;
    }
}
