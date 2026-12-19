package j8;

import com.honeyspace.sdk.database.field.ItemType;

/* JADX INFO: loaded from: classes.dex */
public abstract /* synthetic */ class l0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f15035a;

    static {
        int[] iArr = new int[ItemType.values().length];
        try {
            iArr[ItemType.WIDGET.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr[ItemType.STACKED_WIDGET.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        f15035a = iArr;
    }
}
