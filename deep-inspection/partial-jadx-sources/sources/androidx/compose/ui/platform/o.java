package androidx.compose.ui.platform;

import androidx.lifecycle.Lifecycle;

/* JADX INFO: loaded from: classes.dex */
public abstract /* synthetic */ class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f1457a;

    static {
        int[] iArr = new int[Lifecycle.Event.values().length];
        iArr[Lifecycle.Event.ON_CREATE.ordinal()] = 1;
        iArr[Lifecycle.Event.ON_START.ordinal()] = 2;
        iArr[Lifecycle.Event.ON_STOP.ordinal()] = 3;
        iArr[Lifecycle.Event.ON_DESTROY.ordinal()] = 4;
        f1457a = iArr;
    }
}
