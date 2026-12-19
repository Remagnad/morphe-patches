package mi;

import android.graphics.Bitmap;
import android.graphics.Rect;
import android.view.Display;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.reflection.AbstractBaseReflection;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends AbstractBaseReflection implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f17877e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f17878h;

    public b(int i6) {
        this.f17877e = i6;
        if (i6 == 1) {
            this.f17878h = "AppsEdge.DragAndDropHelperReflection";
            return;
        }
        if (i6 == 2) {
            this.f17878h = "AppsEdge.IntentReflection";
            return;
        }
        if (i6 == 3) {
            this.f17878h = "AppsEdge.LayoutParamsReflection";
            return;
        }
        if (i6 == 4) {
            this.f17878h = "AppsEdge.PendingIntentReflection";
        } else if (i6 != 5) {
            this.f17878h = "AppsEdge.ContextReflection";
        } else {
            this.f17878h = "AppsEdge.SemWindowManagerReflection";
        }
    }

    public final Object a(Object obj) {
        Object objInvokeNormalMethod = invokeNormalMethod(obj, "getDisplay");
        if (objInvokeNormalMethod != null) {
            return (Display) objInvokeNormalMethod;
        }
        return null;
    }

    public final Bitmap b(Object obj, int i6, int i10, Rect rect, int i11, int i12, int i13) {
        Class<?> cls = Integer.TYPE;
        Class<?> cls2 = Boolean.TYPE;
        Boolean bool = Boolean.TRUE;
        Object objInvokeNormalMethod = invokeNormalMethod(obj, "screenshot", new Class[]{cls, cls, cls2, Rect.class, cls, cls, cls2, cls, cls2}, Integer.valueOf(i6), Integer.valueOf(i10), bool, rect, Integer.valueOf(i11), Integer.valueOf(i12), Boolean.FALSE, Integer.valueOf(i13), bool);
        k.k(objInvokeNormalMethod, "null cannot be cast to non-null type android.graphics.Bitmap");
        return (Bitmap) objInvokeNormalMethod;
    }

    @Override // com.honeyspace.common.reflection.AbstractBaseReflection
    public final String getBaseClassName() {
        switch (this.f17877e) {
            case 0:
                return "android.content.Context";
            case 1:
                return "com.samsung.android.multiwindow.DragAndDropHelper";
            case 2:
                return "android.content.Intent";
            case 3:
                return "android.view.WindowManager.LayoutParams";
            case 4:
                return "android.app.PendingIntent";
            default:
                return "com.samsung.android.view.SemWindowManager";
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f17878h;
    }
}
