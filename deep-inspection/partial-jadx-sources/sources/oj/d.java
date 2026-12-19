package oj;

import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.t;
import androidx.recyclerview.widget.y0;
import hc.u2;
import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f19431e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ni.d f19432h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ g f19433i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ RecyclerView f19434j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(ni.d dVar, g gVar, RecyclerView recyclerView, Continuation continuation) {
        super(2, continuation);
        this.f19432h = dVar;
        this.f19433i = gVar;
        this.f19434j = recyclerView;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        d dVar = new d(this.f19432h, this.f19433i, this.f19434j, continuation);
        dVar.f19431e = obj;
        return dVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        d dVar = (d) create((List) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        dVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        List list = (List) this.f19431e;
        ni.d dVar = this.f19432h;
        dVar.getClass();
        gi.k.m(list, "list");
        t tVarG = k9.a.g(new u2(dVar, list, 1));
        ArrayList arrayList = dVar.f18226l;
        arrayList.clear();
        arrayList.addAll(list);
        tVarG.a(new y0(dVar));
        g gVar = this.f19433i;
        if (gVar.f19444l != list.size()) {
            gVar.f19444l = list.size();
            this.f19434j.scrollToPosition(0);
        }
        return n.f17980a;
    }
}
