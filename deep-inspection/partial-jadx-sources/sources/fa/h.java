package fa;

import com.honeyspace.sdk.database.field.ItemType;

/* JADX INFO: loaded from: classes2.dex */
public abstract /* synthetic */ class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f10868a;

    static {
        int[] iArr = new int[ItemType.values().length];
        try {
            iArr[ItemType.APP.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr[ItemType.FOLDER.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        f10868a = iArr;
    }
}
