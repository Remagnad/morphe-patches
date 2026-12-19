package xd;

import com.android.systemui.shared.navigationbar.NavBarEvents;

/* JADX INFO: loaded from: classes2.dex */
public abstract /* synthetic */ class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f25550a;

    static {
        int[] iArr = new int[NavBarEvents.EventType.values().length];
        try {
            iArr[NavBarEvents.EventType.ON_APPEARANCE_CHANGED.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr[NavBarEvents.EventType.ON_ROTATION_LOCKED_CHANGED.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        try {
            iArr[NavBarEvents.EventType.ON_UPDATE_ICON_BITMAP.ordinal()] = 3;
        } catch (NoSuchFieldError unused3) {
        }
        try {
            iArr[NavBarEvents.EventType.ON_UPDATE_NAVBAR_REMOTEVIEWS.ordinal()] = 4;
        } catch (NoSuchFieldError unused4) {
        }
        try {
            iArr[NavBarEvents.EventType.ON_UPDATE_SPLUGIN_BUNDLE.ordinal()] = 5;
        } catch (NoSuchFieldError unused5) {
        }
        try {
            iArr[NavBarEvents.EventType.ON_UPDATE_TASKBAR_VIS_BY_KNOX.ordinal()] = 6;
        } catch (NoSuchFieldError unused6) {
        }
        try {
            iArr[NavBarEvents.EventType.ON_TRANSIENT_SHOWING_CHANGED.ordinal()] = 7;
        } catch (NoSuchFieldError unused7) {
        }
        try {
            iArr[NavBarEvents.EventType.ON_UPDATE_SIDE_BACK_GESTURE_INSETS.ordinal()] = 8;
        } catch (NoSuchFieldError unused8) {
        }
        f25550a = iArr;
    }
}
