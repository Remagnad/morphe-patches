package jc;

import com.honeyspace.sdk.source.ExternalMethodActionType;

/* JADX INFO: loaded from: classes2.dex */
public abstract /* synthetic */ class f0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f15254a;

    static {
        int[] iArr = new int[ExternalMethodActionType.values().length];
        try {
            iArr[ExternalMethodActionType.ADD_ITEM.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr[ExternalMethodActionType.REMOVE_SHORTCUT.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        f15254a = iArr;
    }
}
