package jj;

import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.ItemFactory;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import dj.y;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15684e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeViewModel f15685h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeItem f15686i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(AppsEdgeViewModel appsEdgeViewModel, AppsEdgeItem appsEdgeItem, Continuation continuation) {
        super(2, continuation);
        this.f15685h = appsEdgeViewModel;
        this.f15686i = appsEdgeItem;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new o(this.f15685h, this.f15686i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((o) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0050  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object objQ;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15684e;
        mm.n nVar = mm.n.f17980a;
        if (i6 == 0) {
            uh.a.l0(obj);
            fj.a aVar = this.f15685h.f7768h;
            this.f15684e = 1;
            y yVar = (y) aVar;
            ItemFactory itemFactory = yVar.f9076l;
            AppsEdgeItem appsEdgeItem = this.f15686i;
            ui.i itemData = itemFactory.getItemData(appsEdgeItem);
            if (itemData == null) {
                objQ = nVar;
            } else {
                if (appsEdgeItem.getItem().getId() != -1) {
                    itemData.f24123a = appsEdgeItem.getItem().getId();
                }
                objQ = yVar.f9074j.q(itemData, this);
                if (objQ != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                    objQ = nVar;
                }
            }
            if (objQ == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return nVar;
    }
}
