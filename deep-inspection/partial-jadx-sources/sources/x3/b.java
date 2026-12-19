package x3;

import androidx.window.extensions.WindowExtensionsProvider;
import kotlin.jvm.internal.a0;

/* JADX INFO: loaded from: classes.dex */
public abstract class b {
    static {
        a0.a(b.class).b();
    }

    public static int a() {
        try {
            return WindowExtensionsProvider.getWindowExtensions().getVendorApiLevel();
        } catch (NoClassDefFoundError | UnsupportedOperationException unused) {
            return 0;
        }
    }
}
