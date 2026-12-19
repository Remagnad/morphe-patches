package u4;

import com.honeyspace.sdk.database.field.ItemType;

/* JADX INFO: loaded from: classes.dex */
public abstract /* synthetic */ class r0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f23657a;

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
        f23657a = iArr;
    }
}
