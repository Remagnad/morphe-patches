package androidx.recyclerview.widget;

import android.util.Log;
import android.view.accessibility.AccessibilityNodeInfo;
import java.lang.reflect.InvocationTargetException;

/* JADX INFO: loaded from: classes.dex */
public final class y0 implements x0, n1 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Object f3551e;

    public /* synthetic */ y0(Object obj) {
        this.f3551e = obj;
    }

    public static y0 b(int i6, int i10, int i11) {
        return new y0(AccessibilityNodeInfo.CollectionInfo.obtain(i6, i10, false, i11));
    }

    public static y0 d(int i6, int i10, int i11, int i12, boolean z2) {
        return new y0(AccessibilityNodeInfo.CollectionItemInfo.obtain(i6, i10, i11, i12, false, z2));
    }

    public Object a() {
        return this.f3551e;
    }

    @Override // androidx.recyclerview.widget.x0
    public void c(int i6, int i10) {
        ((k1) this.f3551e).notifyItemMoved(i6, i10);
    }

    public void e() {
        Object obj = this.f3551e;
        try {
            obj.getClass().getDeclaredMethod("setQueryFlags", Integer.TYPE).invoke(obj, 9);
        } catch (Exception e3) {
            Log.d("ShortcutQuery", "setQueryFlags: " + e3);
        }
    }

    @Override // androidx.recyclerview.widget.x0
    public void i(int i6, int i10) {
        ((k1) this.f3551e).notifyItemRangeInserted(i6, i10);
    }

    @Override // androidx.recyclerview.widget.x0
    public void n(int i6, int i10) {
        ((k1) this.f3551e).notifyItemRangeRemoved(i6, i10);
    }

    @Override // androidx.recyclerview.widget.x0
    public void p(int i6, int i10, Object obj) {
        ((k1) this.f3551e).notifyItemRangeChanged(i6, i10, obj);
    }

    public y0() throws IllegalAccessException, InstantiationException, InvocationTargetException {
        Object objNewInstance = Class.forName("com.samsung.android.app.SemExecutableManager$ShortcutQuery").getConstructor(new Class[0]).newInstance(new Object[0]);
        gi.k.l(objNewInstance, "forName(CLASS_NAME).getC…OfNulls(0)).newInstance()");
        this.f3551e = objNewInstance;
    }
}
