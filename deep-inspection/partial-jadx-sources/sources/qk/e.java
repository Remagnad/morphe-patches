package qk;

import androidx.recyclerview.widget.RecyclerView;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f20994e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b f20995h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ RecyclerView f20996i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(b bVar, RecyclerView recyclerView, Continuation continuation) {
        super(2, continuation);
        this.f20995h = bVar;
        this.f20996i = recyclerView;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        e eVar = new e(this.f20995h, this.f20996i, continuation);
        eVar.f20994e = obj;
        return eVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        e eVar = (e) create((List) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        eVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        List list = (List) this.f20994e;
        b bVar = this.f20995h;
        bVar.getClass();
        gi.k.m(list, "list");
        LogTagBuildersKt.info(bVar, "setRecentItems : " + list);
        int size = bVar.f20968p.size();
        ArrayList arrayList = bVar.f20969q;
        arrayList.clear();
        arrayList.addAll(list);
        List listC = bVar.c(arrayList);
        bVar.f20968p = listC;
        if (size == listC.size()) {
            bVar.notifyItemRangeChanged(1, bVar.f20968p.size());
        } else {
            bVar.notifyDataSetChanged();
        }
        if (!list.isEmpty()) {
            this.f20996i.setVisibility(0);
        }
        return mm.n.f17980a;
    }
}
