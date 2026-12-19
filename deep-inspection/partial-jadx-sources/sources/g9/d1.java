package g9;

import com.honeyspace.sdk.database.field.HiddenType;

/* JADX INFO: loaded from: classes.dex */
public abstract /* synthetic */ class d1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f11710a;

    static {
        int[] iArr = new int[HiddenType.values().length];
        try {
            iArr[HiddenType.USER.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr[HiddenType.USER_AND_GAME.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        f11710a = iArr;
    }
}
