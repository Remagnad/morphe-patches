package l2;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.support.v4.media.n;
import com.honeyspace.common.constants.ParserConstants;
import com.sec.android.app.launcher.R;
import gi.k;
import java.lang.reflect.Method;
import java.util.HashMap;
import k2.f;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;
import n0.g;

/* JADX INFO: loaded from: classes.dex */
public final class c extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f16676e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f16677h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ n f16678i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f16679j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(n nVar, Object obj, Continuation continuation) {
        super(2, continuation);
        this.f16678i = nVar;
        this.f16679j = obj;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        c cVar = new c(this.f16678i, this.f16679j, continuation);
        cVar.f16677h = obj;
        return cVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0052  */
    /* JADX WARN: Code duplicated, block: B:27:0x00b5  */
    /* JADX WARN: Code duplicated, block: B:32:0x00c6  */
    /* JADX WARN: Code duplicated, block: B:34:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:36:0x00f4  */
    /* JADX WARN: Code duplicated, block: B:37:0x00f7  */
    /* JADX WARN: Code duplicated, block: B:39:0x00fa  */
    /* JADX WARN: Code duplicated, block: B:44:0x0107  */
    /* JADX WARN: Code duplicated, block: B:52:0x015f A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FlowCollector flowCollector;
        FlowCollector flowCollector2;
        mm.n nVar;
        boolean z2;
        f fVar;
        int i6;
        String str;
        Drawable bitmapDrawable;
        PackageManager packageManagerA;
        Method methodU;
        Drawable applicationIcon;
        Object objM0;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = this.f16676e;
        mm.n nVar2 = mm.n.f17980a;
        Object obj2 = this.f16679j;
        n nVar3 = this.f16678i;
        if (i10 != 0) {
            if (i10 == 1) {
                flowCollector = (FlowCollector) this.f16677h;
                uh.a.l0(obj);
            } else {
                if (i10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return nVar2;
        }
        uh.a.l0(obj);
        flowCollector = (FlowCollector) this.f16677h;
        Object obj3 = ((HashMap) nVar3.f587h).get(obj2);
        if (obj3 != null) {
            this.f16677h = flowCollector;
            this.f16676e = 1;
            if (flowCollector.emit(obj3, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            flowCollector2 = flowCollector;
            nVar = null;
        }
        if (nVar == null) {
            nVar3.getClass();
            n2.c cVar = (n2.c) obj2;
            k.m(cVar, "key");
            e eVar = (e) nVar3.f588i;
            eVar.getClass();
            String str2 = cVar.f18013h;
            z2 = !dn.n.s0(str2);
            fVar = eVar.f16681b;
            i6 = cVar.f18014i;
            str = cVar.f18012e;
            try {
                if (z2 || !(!dn.n.s0(str2))) {
                    fVar.getClass();
                    k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
                    packageManagerA = fVar.a(i6, str);
                    methodU = k9.c.U("android.app.ApplicationPackageManager", "semGetApplicationIconForIconTray", String.class, Integer.TYPE);
                    if (methodU != null) {
                        objM0 = k9.c.m0(packageManagerA, methodU, str, 1);
                        if (objM0 instanceof Drawable) {
                            bitmapDrawable = (Drawable) objM0;
                        } else {
                            bitmapDrawable = null;
                        }
                    } else {
                        bitmapDrawable = null;
                    }
                    if (bitmapDrawable == null) {
                        applicationIcon = fVar.a(i6, str).getApplicationIcon(str);
                        bitmapDrawable = applicationIcon;
                    }
                } else {
                    fVar.getClass();
                    k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
                    ComponentName componentName = new ComponentName(str, str2);
                    PackageManager packageManagerA2 = fVar.a(i6, str);
                    Method methodU2 = k9.c.U("android.app.ApplicationPackageManager", "semGetActivityIconForIconTray", ComponentName.class, Integer.TYPE);
                    if (methodU2 != null) {
                        Object objM1 = k9.c.m0(packageManagerA2, methodU2, componentName, 1);
                        if (objM1 instanceof Drawable) {
                            bitmapDrawable = (Drawable) objM1;
                        } else {
                            bitmapDrawable = null;
                        }
                    } else {
                        bitmapDrawable = null;
                    }
                    if (bitmapDrawable == null) {
                        applicationIcon = fVar.a(i6, str).getActivityIcon(new ComponentName(str, str2));
                        bitmapDrawable = applicationIcon;
                    }
                }
            } catch (PackageManager.NameNotFoundException unused) {
                bitmapDrawable = null;
            }
            if (bitmapDrawable == null) {
                fVar.getClass();
                Object obj4 = g.f17990a;
                bitmapDrawable = o0.b.b(fVar.f16039e, R.drawable.sesl_search_icon_background_borderless);
                k.j(bitmapDrawable);
            }
            fVar.getClass();
            Context context = fVar.f16039e;
            int dimensionPixelSize = context.getResources().getDimensionPixelSize(R.dimen.picker_app_grid_icon_size);
            try {
                Bitmap bitmapCreateScaledBitmap = Bitmap.createScaledBitmap(k9.a.v0(bitmapDrawable, 0, 0, 7), dimensionPixelSize, dimensionPixelSize, true);
                k.l(bitmapCreateScaledBitmap, "createScaledBitmap(drawa…iconSize, iconSize, true)");
                Resources resources = context.getResources();
                k.l(resources, "context.resources");
                bitmapDrawable = new BitmapDrawable(resources, bitmapCreateScaledBitmap);
            } catch (IllegalArgumentException e3) {
                e3.printStackTrace();
            }
            ((HashMap) nVar3.f587h).put(obj2, bitmapDrawable);
            this.f16677h = null;
            this.f16676e = 2;
            if (flowCollector2.emit(bitmapDrawable, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return nVar2;
        flowCollector2 = flowCollector;
        nVar = nVar2;
        if (nVar == null) {
            nVar3.getClass();
            n2.c cVar2 = (n2.c) obj2;
            k.m(cVar2, "key");
            e eVar2 = (e) nVar3.f588i;
            eVar2.getClass();
            String str3 = cVar2.f18013h;
            z2 = !dn.n.s0(str3);
            fVar = eVar2.f16681b;
            i6 = cVar2.f18014i;
            str = cVar2.f18012e;
            if (z2) {
                fVar.getClass();
                k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
                packageManagerA = fVar.a(i6, str);
                methodU = k9.c.U("android.app.ApplicationPackageManager", "semGetApplicationIconForIconTray", String.class, Integer.TYPE);
                if (methodU != null) {
                    objM0 = k9.c.m0(packageManagerA, methodU, str, 1);
                    if (objM0 instanceof Drawable) {
                        bitmapDrawable = (Drawable) objM0;
                    } else {
                        bitmapDrawable = null;
                    }
                } else {
                    bitmapDrawable = null;
                }
                if (bitmapDrawable == null) {
                    applicationIcon = fVar.a(i6, str).getApplicationIcon(str);
                    bitmapDrawable = applicationIcon;
                }
            } else {
                fVar.getClass();
                k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
                packageManagerA = fVar.a(i6, str);
                methodU = k9.c.U("android.app.ApplicationPackageManager", "semGetApplicationIconForIconTray", String.class, Integer.TYPE);
                if (methodU != null) {
                    objM0 = k9.c.m0(packageManagerA, methodU, str, 1);
                    if (objM0 instanceof Drawable) {
                        bitmapDrawable = (Drawable) objM0;
                    } else {
                        bitmapDrawable = null;
                    }
                } else {
                    bitmapDrawable = null;
                }
                if (bitmapDrawable == null) {
                    applicationIcon = fVar.a(i6, str).getApplicationIcon(str);
                    bitmapDrawable = applicationIcon;
                }
            }
            if (bitmapDrawable == null) {
                fVar.getClass();
                Object obj5 = g.f17990a;
                bitmapDrawable = o0.b.b(fVar.f16039e, R.drawable.sesl_search_icon_background_borderless);
                k.j(bitmapDrawable);
            }
            fVar.getClass();
            Context context2 = fVar.f16039e;
            int dimensionPixelSize2 = context2.getResources().getDimensionPixelSize(R.dimen.picker_app_grid_icon_size);
            Bitmap bitmapCreateScaledBitmap2 = Bitmap.createScaledBitmap(k9.a.v0(bitmapDrawable, 0, 0, 7), dimensionPixelSize2, dimensionPixelSize2, true);
            k.l(bitmapCreateScaledBitmap2, "createScaledBitmap(drawa…iconSize, iconSize, true)");
            Resources resources2 = context2.getResources();
            k.l(resources2, "context.resources");
            bitmapDrawable = new BitmapDrawable(resources2, bitmapCreateScaledBitmap2);
            ((HashMap) nVar3.f587h).put(obj2, bitmapDrawable);
            this.f16677h = null;
            this.f16676e = 2;
            if (flowCollector2.emit(bitmapDrawable, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return nVar2;
    }
}
