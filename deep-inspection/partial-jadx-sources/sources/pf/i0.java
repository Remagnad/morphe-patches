package pf;

import com.honeyspace.sdk.database.field.ItemType;

/* JADX INFO: loaded from: classes2.dex */
public abstract /* synthetic */ class i0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f20106a;

    static {
        int[] iArr = new int[ItemType.values().length];
        try {
            iArr[ItemType.APP.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr[ItemType.SHORTCUT.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        try {
            iArr[ItemType.FOLDER.ordinal()] = 3;
        } catch (NoSuchFieldError unused3) {
        }
        f20106a = iArr;
    }
}
