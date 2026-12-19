package pf;

import com.honeyspace.common.postposition.PostPositionActionType;

/* JADX INFO: loaded from: classes2.dex */
public abstract /* synthetic */ class s {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f20253a;

    static {
        int[] iArr = new int[PostPositionActionType.values().length];
        try {
            iArr[PostPositionActionType.ADD_APP_ITEM.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr[PostPositionActionType.FOLDER_CREATED.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        try {
            iArr[PostPositionActionType.ADDED_INTO_FOLDER.ordinal()] = 3;
        } catch (NoSuchFieldError unused3) {
        }
        try {
            iArr[PostPositionActionType.NO_ACTION.ordinal()] = 4;
        } catch (NoSuchFieldError unused4) {
        }
        f20253a = iArr;
    }
}
