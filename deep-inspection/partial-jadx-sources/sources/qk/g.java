package qk;

import androidx.recyclerview.widget.RecyclerView;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f21000e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b f21001h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ RecyclerView f21002i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(b bVar, RecyclerView recyclerView, Continuation continuation) {
        super(2, continuation);
        this.f21001h = bVar;
        this.f21002i = recyclerView;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        g gVar = new g(this.f21001h, this.f21002i, continuation);
        gVar.f21000e = obj;
        return gVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        g gVar = (g) create((List) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        gVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        List list = (List) this.f21000e;
        b bVar = this.f21001h;
        bVar.getClass();
        gi.k.m(list, "list");
        LogTagBuildersKt.info(bVar, "setMwItems : " + list.size());
        ArrayList arrayList = bVar.f20973u;
        arrayList.clear();
        arrayList.addAll(list);
        bVar.f20972t = bVar.c(arrayList);
        int iE = bVar.e(bVar.f20970r) + bVar.e(bVar.f20968p) + 3;
        bVar.notifyItemRangeChanged(iE, bVar.getItemCount() - iE);
        if (!list.isEmpty()) {
            this.f21002i.setVisibility(0);
        }
        return mm.n.f17980a;
    }
}
