package of;

import com.honeyspace.ui.common.accessibility.CustomAction;

/* JADX INFO: loaded from: classes2.dex */
public abstract /* synthetic */ class b0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f18947a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final /* synthetic */ int[] f18948b;

    static {
        int[] iArr = new int[CustomAction.EndReason.values().length];
        try {
            iArr[CustomAction.EndReason.SELF.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr[CustomAction.EndReason.PAIR.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        try {
            iArr[CustomAction.EndReason.ETC.ordinal()] = 3;
        } catch (NoSuchFieldError unused3) {
        }
        f18947a = iArr;
        int[] iArr2 = new int[CustomAction.MoveType.values().length];
        try {
            iArr2[CustomAction.MoveType.MOVE_TO_POINT.ordinal()] = 1;
        } catch (NoSuchFieldError unused4) {
        }
        try {
            iArr2[CustomAction.MoveType.MOVE_TO_FOLDER.ordinal()] = 2;
        } catch (NoSuchFieldError unused5) {
        }
        try {
            iArr2[CustomAction.MoveType.MAKE_FOLDER.ordinal()] = 3;
        } catch (NoSuchFieldError unused6) {
        }
        f18948b = iArr2;
    }
}
