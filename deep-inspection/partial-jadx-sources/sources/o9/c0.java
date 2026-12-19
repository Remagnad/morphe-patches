package o9;

import android.content.ContentResolver;
import android.content.Context;
import android.content.pm.PackageManager;
import android.os.CancellationSignal;
import com.honeyspace.common.log.LogTagBuildersKt;
import f9.c1;
import f9.k2;
import f9.m0;
import f9.r1;
import g9.e3;
import g9.g3;
import g9.i3;
import g9.l1;
import g9.t2;
import g9.u1;
import g9.x2;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.JobKt;

/* JADX INFO: loaded from: classes.dex */
public final class c0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f18623e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ k0 f18624h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ String f18625i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c0(k0 k0Var, String str, Continuation continuation) {
        super(2, continuation);
        this.f18624h = k0Var;
        this.f18625i = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new c0(this.f18624h, this.f18625i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f18623e;
        if (i6 == 0) {
            uh.a.l0(obj);
            k0 k0Var = this.f18624h;
            q qVar = k0Var.f18684i;
            String str = this.f18625i;
            qVar.b(str);
            g9.w wVarB = k0.b(k0Var);
            l9.b bVar = k0Var.f18683h;
            bVar.getClass();
            Context context = k0Var.f18682e;
            gi.k.m(context, "context");
            gi.k.m(wVarB, "dataModelDependencies");
            ArrayList arrayList = new ArrayList();
            gl.t tVar = (gl.t) wVarB;
            arrayList.add(new l9.a(new g3((k2) tVar.f12491j0.get(), str)));
            ContentResolver contentResolver = context.getContentResolver();
            gi.k.l(contentResolver, "context.contentResolver");
            arrayList.add(new l9.a(new l1(str, contentResolver, bVar.f16770h, tVar.m0(), bVar.f16771i, bVar.f16775m, (r1) tVar.f12549z0.get())));
            arrayList.add(new l9.a(new u1(str, tVar.m0(), (g9.c) tVar.f12540w0.get(), bVar.f16775m, (r1) tVar.f12549z0.get(), bVar.f16770h)));
            ContentResolver contentResolver2 = context.getContentResolver();
            gi.k.l(contentResolver2, "context.contentResolver");
            arrayList.add(new l9.a(new x2(str, contentResolver2, (f9.y) tVar.f12499l0.get(), tVar.m0())));
            arrayList.add(new l9.a(new t2(str, tVar.m0(), bVar.f16770h)));
            for (String str2 : bVar.f16776n) {
                c1 activeSearchableFor = bVar.f16769e.getActiveSearchableFor(str2);
                if (activeSearchableFor != null) {
                    ContentResolver contentResolver3 = context.getContentResolver();
                    gi.k.l(contentResolver3, "context.contentResolver");
                    PackageManager packageManager = context.getPackageManager();
                    gi.k.l(packageManager, "context.packageManager");
                    g9.f0 f0VarB = bVar.b(activeSearchableFor, str, contentResolver3, packageManager, wVarB);
                    if ((f0VarB != null ? Boolean.valueOf(arrayList.add(new l9.a(f0VarB))) : null) == null) {
                    }
                }
                LogTagBuildersKt.info(bVar, "getLightSearchWorkers: no engine for  " + str2);
            }
            if (e9.c.f9250a) {
                arrayList.add(new l9.a(new i3(tVar.m0(), context.getContentResolver(), str)));
            }
            arrayList.add(new l9.a(new g9.k2(str, context.getContentResolver(), (m0) tVar.f12543x0.get())));
            arrayList.add(new l9.a(new e3(str)));
            List list = k0Var.f18689n;
            ArrayList arrayList2 = new ArrayList(cn.n.u0(list, 10));
            Iterator it = list.iterator();
            while (it.hasNext()) {
                arrayList2.add(((l9.a) it.next()).f16767a.e());
            }
            k0Var.f18690o = nm.m.R0(cn.n.v0(arrayList2), new s(k0Var, 1));
            CancellationSignal cancellationSignal = k0Var.f18686k;
            CoroutineScope coroutineScope = k0Var.f18687l;
            gi.k.j(coroutineScope);
            k0Var.f18691p = new g9.v(context, cancellationSignal, coroutineScope, k0Var.f18685j);
            if (JobKt.isActive(getContext())) {
                l9.d dVar = new l9.d(k0Var.f18689n, arrayList);
                this.f18623e = 1;
                if (dVar.g(k0Var.f18694s, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
