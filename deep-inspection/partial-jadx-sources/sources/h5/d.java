package h5;

import android.os.SystemProperties;

/* JADX INFO: loaded from: classes.dex */
public abstract class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final boolean f12735a;

    static {
        f12735a = SystemProperties.getBoolean("persist.wm.debug.shell_transit", true) && SystemProperties.getBoolean("persist.wm.debug.shell_transit_rotate", false);
    }
}
