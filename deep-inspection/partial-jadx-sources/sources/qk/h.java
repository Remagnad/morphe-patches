package qk;

import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.t;
import androidx.recyclerview.widget.y0;
import hc.u2;
import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f21003e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b f21004h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ RecyclerView f21005i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(b bVar, RecyclerView recyclerView, Continuation continuation) {
        super(2, continuation);
        this.f21004h = bVar;
        this.f21005i = recyclerView;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        h hVar = new h(this.f21004h, this.f21005i, continuation);
        hVar.f21003e = obj;
        return hVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        h hVar = (h) create((List) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        hVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        List list = (List) this.f21003e;
        b bVar = this.f21004h;
        bVar.getClass();
        gi.k.m(list, "list");
        t tVarG = k9.a.g(new u2(bVar, list, 2));
        ArrayList arrayList = bVar.w;
        arrayList.clear();
        arrayList.addAll(list);
        bVar.f20974v = bVar.c(arrayList);
        tVarG.a(new y0(bVar));
        this.f21005i.scrollToPosition(0);
        return mm.n.f17980a;
    }
}
