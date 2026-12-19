package qk;

import androidx.recyclerview.widget.RecyclerView;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f20997e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b f20998h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ RecyclerView f20999i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(b bVar, RecyclerView recyclerView, Continuation continuation) {
        super(2, continuation);
        this.f20998h = bVar;
        this.f20999i = recyclerView;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        f fVar = new f(this.f20998h, this.f20999i, continuation);
        fVar.f20997e = obj;
        return fVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        f fVar = (f) create((List) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        fVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        List list = (List) this.f20997e;
        b bVar = this.f20998h;
        bVar.getClass();
        gi.k.m(list, "list");
        LogTagBuildersKt.info(bVar, "setMostUsedItems : " + list);
        ArrayList arrayList = bVar.f20971s;
        arrayList.clear();
        arrayList.addAll(list);
        bVar.f20970r = bVar.c(arrayList);
        int iE = bVar.e(bVar.f20968p) + 2;
        bVar.notifyItemRangeChanged(iE, bVar.getItemCount() - iE);
        if (!list.isEmpty()) {
            this.f20999i.setVisibility(0);
        }
        return mm.n.f17980a;
    }
}
