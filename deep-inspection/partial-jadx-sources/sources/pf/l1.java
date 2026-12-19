package pf;

import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.ExternalMethodActionType;

/* JADX INFO: loaded from: classes2.dex */
public abstract /* synthetic */ class l1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f20165a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final /* synthetic */ int[] f20166b;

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
            iArr[ItemType.WIDGET.ordinal()] = 3;
        } catch (NoSuchFieldError unused3) {
        }
        try {
            iArr[ItemType.FOLDER.ordinal()] = 4;
        } catch (NoSuchFieldError unused4) {
        }
        f20165a = iArr;
        int[] iArr2 = new int[ExternalMethodActionType.values().length];
        try {
            iArr2[ExternalMethodActionType.ADD_ITEM.ordinal()] = 1;
        } catch (NoSuchFieldError unused5) {
        }
        try {
            iArr2[ExternalMethodActionType.REMOVE_SHORTCUT.ordinal()] = 2;
        } catch (NoSuchFieldError unused6) {
        }
        try {
            iArr2[ExternalMethodActionType.REMOVE_WIDGET.ordinal()] = 3;
        } catch (NoSuchFieldError unused7) {
        }
        try {
            iArr2[ExternalMethodActionType.REMOVE_PAGE.ordinal()] = 4;
        } catch (NoSuchFieldError unused8) {
        }
        f20166b = iArr2;
    }
}
