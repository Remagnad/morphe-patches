package ql;

import com.honeyspace.common.data.PanelState;

/* JADX INFO: loaded from: classes2.dex */
public abstract /* synthetic */ class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f21024a;

    static {
        int[] iArr = new int[PanelState.values().length];
        try {
            iArr[PanelState.OPEN.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr[PanelState.CLOSE.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        try {
            iArr[PanelState.TOGGLE.ordinal()] = 3;
        } catch (NoSuchFieldError unused3) {
        }
        try {
            iArr[PanelState.UPDATE_POSITION.ordinal()] = 4;
        } catch (NoSuchFieldError unused4) {
        }
        f21024a = iArr;
    }
}
