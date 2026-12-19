package cl;

import android.os.Bundle;
import android.util.Log;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends k.d {
    public o() {
        super("com.samsung.android.cocktailbar.SemAbsCocktailLoadablePanel$CocktailLoadablePanelListener");
    }

    @Override // k.d
    public final Object g(Object obj, Method method, Object[] objArr) {
        if (!"sendOptions".equals(method.getName())) {
            return super.g(obj, method, objArr);
        }
        Bundle bundle = (Bundle) objArr[0];
        if (bundle != null && bundle.getBoolean("open_panel", false)) {
            Log.i("Edge.AbstractProxyReflection", "open_panel");
            k9.a.z();
        }
        return null;
    }
}
