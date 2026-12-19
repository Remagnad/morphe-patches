package jc;

import com.honeyspace.sdk.database.field.DisplayType;

/* JADX INFO: loaded from: classes2.dex */
public abstract /* synthetic */ class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f15188a;

    static {
        int[] iArr = new int[DisplayType.values().length];
        try {
            iArr[DisplayType.COVER.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr[DisplayType.MAIN.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        f15188a = iArr;
    }
}
