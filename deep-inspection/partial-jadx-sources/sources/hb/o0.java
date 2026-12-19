package hb;

import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.ExternalMethodActionType;

/* JADX INFO: loaded from: classes2.dex */
public abstract /* synthetic */ class o0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f13132a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final /* synthetic */ int[] f13133b;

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
        f13132a = iArr;
        int[] iArr2 = new int[ExternalMethodActionType.values().length];
        try {
            iArr2[ExternalMethodActionType.REMOVE_SHORTCUT.ordinal()] = 1;
        } catch (NoSuchFieldError unused3) {
        }
        try {
            iArr2[ExternalMethodActionType.ADD_ITEM.ordinal()] = 2;
        } catch (NoSuchFieldError unused4) {
        }
        try {
            iArr2[ExternalMethodActionType.REPLACE_ITEM.ordinal()] = 3;
        } catch (NoSuchFieldError unused5) {
        }
        f13133b = iArr2;
    }
}
