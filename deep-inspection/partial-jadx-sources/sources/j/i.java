package j;

import android.view.InflateException;
import android.view.MenuItem;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public final class i implements MenuItem.OnMenuItemClickListener {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final Class[] f14660i = {MenuItem.class};

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Object f14661e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Method f14662h;

    public i(Object obj, String str) {
        this.f14661e = obj;
        Class<?> cls = obj.getClass();
        try {
            this.f14662h = cls.getMethod(str, f14660i);
        } catch (Exception e3) {
            StringBuilder sbT = android.support.v4.media.e.t("Couldn't resolve menu item onClick handler ", str, " in class ");
            sbT.append(cls.getName());
            InflateException inflateException = new InflateException(sbT.toString());
            inflateException.initCause(e3);
            throw inflateException;
        }
    }

    @Override // android.view.MenuItem.OnMenuItemClickListener
    public final boolean onMenuItemClick(MenuItem menuItem) {
        Method method = this.f14662h;
        try {
            Class<?> returnType = method.getReturnType();
            Class<?> cls = Boolean.TYPE;
            Object obj = this.f14661e;
            if (returnType == cls) {
                return ((Boolean) method.invoke(obj, menuItem)).booleanValue();
            }
            method.invoke(obj, menuItem);
            return true;
        } catch (Exception e3) {
            throw new RuntimeException(e3);
        }
    }
}
