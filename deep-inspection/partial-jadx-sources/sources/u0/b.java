package u0;

import android.os.Bundle;
import android.util.Size;
import android.util.SizeF;

/* JADX INFO: loaded from: classes.dex */
public abstract class b {
    public static final void a(Bundle bundle, String str, Size size) {
        gi.k.m(bundle, "bundle");
        gi.k.m(str, "key");
        bundle.putSize(str, size);
    }

    public static final void b(Bundle bundle, String str, SizeF sizeF) {
        gi.k.m(bundle, "bundle");
        gi.k.m(str, "key");
        bundle.putSizeF(str, sizeF);
    }
}
