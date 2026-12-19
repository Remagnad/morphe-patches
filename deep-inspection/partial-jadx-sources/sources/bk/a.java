package bk;

import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.support.v4.media.e;
import android.util.Log;
import com.honeyspace.common.reflection.AbstractBaseReflection;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends AbstractBaseReflection {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f3875e;

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ a() {
        this(2);
        this.f3875e = 2;
    }

    public final int a(Object obj) {
        Object normalValue = getNormalValue(obj, "assetsSeq");
        if (normalValue != null) {
            return ((Integer) normalValue).intValue();
        }
        return -1;
    }

    public final Intent b(Object obj) {
        Object objInvokeNormalMethod = invokeNormalMethod(obj, "getIntent");
        if (objInvokeNormalMethod != null) {
            return (Intent) objInvokeNormalMethod;
        }
        return null;
    }

    public final Resources c(int i6, PackageManager packageManager, String str) {
        Object objInvokeNormalMethod = invokeNormalMethod(packageManager, "getResourcesForApplicationAsUser", new Class[]{String.class, Integer.TYPE}, str, Integer.valueOf(i6));
        if (objInvokeNormalMethod != null) {
            return (Resources) objInvokeNormalMethod;
        }
        return null;
    }

    public final boolean d(int i6, Object obj) {
        Object objInvokeNormalMethod = invokeNormalMethod(obj, "isCarrierLockEnabled", new Class[]{Integer.TYPE}, Integer.valueOf(i6));
        return objInvokeNormalMethod != null && ((Boolean) objInvokeNormalMethod).booleanValue();
    }

    public final void e(Object obj, Object obj2) {
        try {
            invokeNormalMethod(obj, "setListener", new Class[]{Class.forName("com.samsung.android.cocktailbar.SemAbsCocktailLoadablePanel$CocktailLoadablePanelListener")}, obj2);
        } catch (ClassNotFoundException e3) {
            e3.printStackTrace();
            Log.i("sAbsCocktailLoadableRef", "setListener fail");
        }
    }

    public final void f(Class[] clsArr, Object obj, cl.b bVar) {
        invokeNormalMethod(obj, "setListener", clsArr, bVar);
    }

    public final void g(Object obj, Object obj2) {
        try {
            invokeNormalMethod(obj, "setOnCocktailClickHander", new Class[]{Class.forName("com.samsung.android.cocktailbar.SemAbsCocktailLoadablePanel$OnCocktailClickHandler")}, obj2);
        } catch (ClassNotFoundException e3) {
            e3.printStackTrace();
            Log.i("sAbsCocktailLoadableRef", "setOnCocktailClickHander fail");
        }
    }

    @Override // com.honeyspace.common.reflection.AbstractBaseReflection
    public final String getBaseClassName() {
        switch (this.f3875e) {
            case 0:
                return "android.app.ActivityOptions";
            case 1:
                return "android.app.Activity";
            case 2:
                return "android.app.IActivityManager";
            case 3:
                return "android.app.PendingIntent";
            case 4:
                return "com.samsung.android.tsp.SemTspStateManager";
            case 5:
                return "android.content.res.Configuration";
            case 6:
                return "android.os.UserHandle";
            case 7:
                return "android.app.AppGlobals";
            case 8:
                return "android.content.pm.PackageManager";
            case 9:
                return "com.samsung.android.widget.SemLockPatternUtils";
            case 10:
                return "android.os.ServiceManager";
            case 11:
                return "com.samsung.android.cocktailbar.AbsCocktailLoadablePanel";
            case 12:
                return "com.samsung.android.cocktailbar.SemAbsCocktailLoadablePanel";
            case 13:
                return "com.samsung.android.cocktailbar.SemCocktailBarManager";
            case 14:
                return "android.view.DisplayInfo";
            case 15:
                return "android.view.Display";
            default:
                return "com.samsung.android.view.SemWindowManager";
        }
    }

    public final void h(Class[] clsArr, Object obj, cl.a aVar) {
        invokeNormalMethod(obj, "setOnCocktailClickHandler", clsArr, aVar);
    }

    public /* synthetic */ a(int i6) {
        this.f3875e = i6;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ a(e eVar) {
        this(7);
        this.f3875e = 7;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ a(Object obj) {
        this(6);
        this.f3875e = 6;
    }
}
