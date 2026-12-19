package hk;

import android.content.Context;
import android.graphics.Rect;
import android.view.Display;
import android.view.DisplayCutout;

/* JADX INFO: loaded from: classes2.dex */
public abstract class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Rect f13903a = new Rect();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Rect f13904b = new Rect();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Rect f13905c = new Rect();

    public static void a(Context context) {
        if (zn.a.f26469u == null) {
            zn.a.f26469u = new bk.a(15);
        }
        bk.a aVar = zn.a.f26469u;
        Object objInvokeNormalMethod = tm.a.A().invokeNormalMethod(context, "getDisplay");
        Display display = objInvokeNormalMethod != null ? (Display) objInvokeNormalMethod : null;
        if (zn.a.f26470v == null) {
            zn.a.f26470v = new bk.a(14);
        }
        Object objCreateInstance = zn.a.f26470v.createInstance();
        aVar.invokeNormalMethod(display, "getDisplayInfo", new Class[]{aVar.loadClassIfNeeded("android.view.DisplayInfo")}, objCreateInstance);
        if (zn.a.f26470v == null) {
            zn.a.f26470v = new bk.a(14);
        }
        DisplayCutout displayCutout = (DisplayCutout) zn.a.f26470v.getNormalValue(objCreateInstance, "displayCutout");
        Rect rect = f13905c;
        Rect rect2 = f13904b;
        Rect rect3 = f13903a;
        if (displayCutout != null) {
            rect3.set(new Rect(displayCutout.getSafeInsetLeft(), displayCutout.getSafeInsetTop(), displayCutout.getSafeInsetRight(), displayCutout.getSafeInsetBottom()));
            rect2.set(displayCutout.getBoundingRectRight());
            rect.set(displayCutout.getBoundingRectLeft());
        } else {
            rect3.set(new Rect());
            rect2.set(new Rect());
            rect.set(new Rect());
        }
    }
}
