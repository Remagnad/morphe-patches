package j8;

import com.honeyspace.common.utils.BnrUtils;

/* JADX INFO: loaded from: classes.dex */
public abstract /* synthetic */ class f0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f14959a;

    static {
        int[] iArr = new int[BnrUtils.Action.values().length];
        try {
            iArr[BnrUtils.Action.BACKUP.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        f14959a = iArr;
    }
}
