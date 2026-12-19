package ma;

import com.honeyspace.common.postposition.PostPositionActionType;

/* JADX INFO: loaded from: classes2.dex */
public abstract /* synthetic */ class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f17610a;

    static {
        int[] iArr = new int[PostPositionActionType.values().length];
        try {
            iArr[PostPositionActionType.FOLDER_CREATED.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr[PostPositionActionType.ADDED_INTO_FOLDER.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        f17610a = iArr;
    }
}
