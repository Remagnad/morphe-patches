package o9;

import android.content.ContentResolver;
import android.content.Context;
import android.content.pm.PackageManager;
import com.honeyspace.common.log.LogTagBuildersKt;
import f9.c1;
import f9.m0;
import f9.p1;
import f9.r1;
import g9.i3;
import g9.k2;
import g9.t2;
import g9.u1;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.JobKt;

/* JADX INFO: loaded from: classes.dex */
public final class v extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f18734e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ k0 f18735h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ String f18736i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v(k0 k0Var, String str, Continuation continuation) {
        super(2, continuation);
        this.f18735h = k0Var;
        this.f18736i = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new v(this.f18735h, this.f18736i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((v) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        gl.t tVar;
        String str;
        p1 p1Var;
        ArrayList arrayList;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f18734e;
        k0 k0Var = this.f18735h;
        if (i6 == 0) {
            uh.a.l0(obj);
            l9.b bVar = k0Var.f18683h;
            g9.w wVarB = k0.b(k0Var);
            bVar.getClass();
            Context context = k0Var.f18682e;
            gi.k.m(context, "context");
            String str2 = this.f18736i;
            gi.k.m(str2, "keyword");
            gi.k.m(wVarB, "dataModelDependencies");
            ArrayList arrayListA = bVar.a(context, str2, wVarB);
            gl.t tVar2 = (gl.t) wVarB;
            arrayListA.add(new l9.a(new u1(str2, tVar2.m0(), (g9.c) tVar2.f12540w0.get(), bVar.f16775m, (r1) tVar2.f12549z0.get(), bVar.f16770h)));
            arrayListA.add(new l9.a(new t2(str2, tVar2.m0(), bVar.f16770h)));
            p1 p1Var2 = bVar.f16769e;
            for (String str3 : p1Var2.getCandidateSearchableKeys()) {
                c1 activeSearchableFor = p1Var2.getActiveSearchableFor(str3);
                if (activeSearchableFor != null) {
                    ContentResolver contentResolver = context.getContentResolver();
                    gi.k.l(contentResolver, "context.contentResolver");
                    PackageManager packageManager = context.getPackageManager();
                    gi.k.l(packageManager, "context.packageManager");
                    tVar = tVar2;
                    p1Var = p1Var2;
                    arrayList = arrayListA;
                    str = str2;
                    g9.f0 f0VarB = bVar.b(activeSearchableFor, str2, contentResolver, packageManager, wVarB);
                    if ((f0VarB != null ? Boolean.valueOf(arrayList.add(new l9.a(f0VarB))) : null) == null) {
                    }
                    tVar2 = tVar;
                    str2 = str;
                    arrayListA = arrayList;
                    p1Var2 = p1Var;
                } else {
                    tVar = tVar2;
                    str = str2;
                    p1Var = p1Var2;
                    arrayList = arrayListA;
                }
                LogTagBuildersKt.info(bVar, "getFullSearchWorkers: no engine for  " + str3);
                tVar2 = tVar;
                str2 = str;
                arrayListA = arrayList;
                p1Var2 = p1Var;
            }
            gl.t tVar3 = tVar2;
            ArrayList arrayList2 = arrayListA;
            String str4 = str2;
            if (e9.c.f9250a) {
                arrayList2.add(new l9.a(new i3(tVar3.m0(), context.getContentResolver(), str4)));
            }
            arrayList2.add(new l9.a(new k2(str4, context.getContentResolver(), (m0) tVar3.f12543x0.get())));
            if (JobKt.isActive(getContext())) {
                l9.d dVar = new l9.d(k0Var.f18689n, arrayList2);
                this.f18734e = 1;
                if (dVar.g(k0Var.f18694s, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            return mm.n.f17980a;
        }
        if (i6 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        k0Var.f18693r = 3;
        return mm.n.f17980a;
    }
}
