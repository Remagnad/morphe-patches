package w9;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.PackageManager;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.os.UserHandle;
import android.util.Log;
import c9.w0;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconAndLabel;
import gi.k;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;

/* JADX INFO: loaded from: classes.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f24957a = "PackageIconMaker";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f24958b = 16;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f24959c = 32;

    @Inject
    public i() {
    }

    public static Bitmap c(Drawable drawable) {
        if (drawable == null) {
            return null;
        }
        try {
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight(), Bitmap.Config.ARGB_8888);
            Canvas canvas = new Canvas(bitmapCreateBitmap);
            drawable.setBounds(0, 0, canvas.getWidth(), canvas.getHeight());
            drawable.draw(canvas);
            return bitmapCreateBitmap;
        } catch (Exception e3) {
            Log.i("getBitmapFromDrawable", e3.toString());
            return null;
        }
    }

    public final IconAndLabel a(ComponentName componentName, PackageManager packageManager) {
        k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        Bitmap bitmapC = c(packageManager.semGetActivityIconForIconTray(new ComponentName(componentName.getPackageName(), componentName.getClassName()), this.f24959c | this.f24958b));
        CharSequence charSequenceLoadLabel = packageManager.getActivityInfo(new ComponentName(componentName.getPackageName(), componentName.getClassName()), 0).loadLabel(packageManager);
        k.l(charSequenceLoadLabel, "it");
        return new IconAndLabel(bitmapC, charSequenceLoadLabel);
    }

    public final IconAndLabel b(PackageManager packageManager, String str) {
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        Bitmap bitmapC = c(packageManager.semGetApplicationIconForIconTray(str, this.f24959c | this.f24958b));
        CharSequence applicationLabel = packageManager.getApplicationLabel(packageManager.getApplicationInfo(str, 0));
        k.l(applicationLabel, "it");
        return new IconAndLabel(bitmapC, applicationLabel);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object d(s9.g gVar, ComponentName componentName, int i6, Continuation continuation) {
        g gVar2;
        if (continuation instanceof g) {
            gVar2 = (g) continuation;
            int i10 = gVar2.f24952k;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                gVar2.f24952k = i10 - Integer.MIN_VALUE;
            } else {
                gVar2 = new g(this, continuation);
            }
        } else {
            gVar2 = new g(this, continuation);
        }
        Object objA = gVar2.f24950i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = gVar2.f24952k;
        if (i11 != 0) {
            if (i11 == 1) {
                componentName = gVar2.f24949h;
                gVar = gVar2.f24948e;
                uh.a.l0(objA);
            } else {
                if (i11 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(objA);
            }
            return objA;
        }
        uh.a.l0(objA);
        gVar2.f24948e = gVar;
        gVar2.f24949h = componentName;
        gVar2.f24952k = 1;
        objA = gVar.a(componentName, i6, false, gVar2);
        if (objA == coroutine_suspended) {
            return coroutine_suspended;
        }
        objA = (IconAndLabel) objA;
        if (objA == null) {
            String packageName = componentName.getPackageName();
            k.l(packageName, "componentName.packageName");
            UserHandle userHandleForUid = UserHandle.getUserHandleForUid(0);
            k.l(userHandleForUid, "getUserHandleForUid(0)");
            gVar.getClass();
            ComponentKey componentKey = new ComponentKey(new ComponentName(packageName, packageName.concat(".")), userHandleForUid);
            gVar2.f24948e = null;
            gVar2.f24949h = null;
            gVar2.f24952k = 2;
            objA = gVar.f22164b.getIconSource().getAppIconAndLabel(componentKey, true, gVar2);
            if (objA != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                objA = (IconAndLabel) objA;
            }
            if (objA == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return objA;
    }

    public final IconAndLabel e(PackageManager packageManager, ComponentName componentName, int i6) {
        k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        CharSequence charSequence = "";
        try {
            Bitmap bitmapC = c(packageManager.getResourcesForApplication(componentName.getPackageName()).getDrawableForDensity(packageManager.getApplicationInfo(componentName.getPackageName(), 0).icon, i6, null));
            String className = componentName.getClassName();
            k.l(className, "componentName.className");
            boolean z2 = true;
            if (className.length() > 0) {
                CharSequence charSequenceLoadLabel = packageManager.getActivityInfo(componentName, 0).loadLabel(packageManager);
                k.l(charSequenceLoadLabel, "it");
                charSequence = charSequenceLoadLabel;
            }
            if (charSequence.length() != 0) {
                z2 = false;
            }
            if (z2) {
                CharSequence charSequenceLoadLabel2 = packageManager.getApplicationInfo(componentName.getPackageName(), 0).loadLabel(packageManager);
                k.l(charSequenceLoadLabel2, "it");
                charSequence = charSequenceLoadLabel2;
            }
            return new IconAndLabel(bitmapC, charSequence);
        } catch (PackageManager.NameNotFoundException e3) {
            Log.e(this.f24957a, "exception : " + componentName.getPackageName() + ", " + e3);
            return new IconAndLabel(null, charSequence);
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object f(Context context, w0 w0Var, s9.g gVar, Continuation continuation) {
        h hVar;
        Exception e3;
        if (continuation instanceof h) {
            hVar = (h) continuation;
            int i6 = hVar.f24956j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                hVar.f24956j = i6 - Integer.MIN_VALUE;
            } else {
                hVar = new h(this, continuation);
            }
        } else {
            hVar = new h(this, continuation);
        }
        Object objD = hVar.f24954h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = hVar.f24956j;
        boolean z2 = true;
        if (i10 != 0) {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            w0 w0Var2 = hVar.f24953e;
            try {
                uh.a.l0(objD);
            } catch (Exception e10) {
                e3 = e10;
                w0Var = w0Var2;
                Log.i("pm exception", e3.toString());
                return new IconAndLabel(null, w0Var.d());
            }
        }
        uh.a.l0(objD);
        PackageManager packageManager = context.getPackageManager();
        int iSemGetMyUserId = UserHandle.semGetMyUserId();
        ComponentName componentNameC = w0Var.c();
        if (componentNameC != null) {
            try {
                String packageName = componentNameC.getPackageName();
                k.l(packageName, "componentName.packageName");
                if (packageName.length() > 0) {
                    hVar.f24953e = w0Var;
                    hVar.f24956j = 1;
                    objD = d(gVar, componentNameC, iSemGetMyUserId, hVar);
                    return objD == coroutine_suspended ? coroutine_suspended : objD;
                }
            } catch (Exception e11) {
                e3 = e11;
                Log.i("pm exception", e3.toString());
            }
        }
        if (w0Var.a().length() > 0) {
            k.l(packageManager, "pm");
            return a(new ComponentName(w0Var.d(), w0Var.a()), packageManager);
        }
        if (w0Var.d().length() <= 0) {
            z2 = false;
        }
        if (z2) {
            k.l(packageManager, "pm");
            return b(packageManager, w0Var.d());
        }
        return new IconAndLabel(null, w0Var.d());
    }
}
