package oc;

import android.view.View;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f18898e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ s f18899h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(s sVar, Continuation continuation) {
        super(2, continuation);
        this.f18899h = sVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        o oVar = new o(this.f18899h, continuation);
        oVar.f18898e = ((Boolean) obj).booleanValue();
        return oVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        o oVar = (o) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        oVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f18898e;
        s sVar = this.f18899h;
        if (z2) {
            lc.a aVar = sVar.f18917u;
            if (aVar == null) {
                gi.k.Z("overlayAppsBinding");
                throw null;
            }
            aVar.f16829j.setVisibility(0);
            View view = sVar.f18920y;
            if (view != null) {
                view.setVisibility(8);
            }
        } else {
            lc.a aVar2 = sVar.f18917u;
            if (aVar2 == null) {
                gi.k.Z("overlayAppsBinding");
                throw null;
            }
            aVar2.f16829j.setVisibility(8);
            View view2 = sVar.f18920y;
            if (view2 != null) {
                view2.setVisibility(0);
            }
        }
        return mm.n.f17980a;
    }
}
