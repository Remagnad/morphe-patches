package u0;

import android.os.Bundle;
import android.os.IBinder;

/* JADX INFO: loaded from: classes.dex */
public abstract class a {
    public static final void a(Bundle bundle, String str, IBinder iBinder) {
        gi.k.m(bundle, "bundle");
        gi.k.m(str, "key");
        bundle.putBinder(str, iBinder);
    }
}
