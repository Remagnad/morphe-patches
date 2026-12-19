package jj;

import com.honeyspace.sdk.database.field.ItemType;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import dj.y;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15669e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeViewModel f15670h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeItem f15671i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(AppsEdgeViewModel appsEdgeViewModel, AppsEdgeItem appsEdgeItem, Continuation continuation) {
        super(2, continuation);
        this.f15670h = appsEdgeViewModel;
        this.f15671i = appsEdgeItem;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new i(this.f15670h, this.f15671i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((i) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0058  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object objS;
        ui.i itemData;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15669e;
        mm.n nVar = mm.n.f17980a;
        if (i6 == 0) {
            uh.a.l0(obj);
            fj.a aVar = this.f15670h.f7768h;
            this.f15669e = 1;
            y yVar = (y) aVar;
            yVar.getClass();
            AppsEdgeItem appsEdgeItem = this.f15671i;
            if (!gi.k.d(appsEdgeItem.getType(), ItemType.APP.getValue()) || (itemData = yVar.f9076l.getItemData(appsEdgeItem)) == null) {
                objS = nVar;
            } else {
                itemData.f24123a = appsEdgeItem.getItem().getId();
                objS = yVar.f9074j.s(itemData, this);
                if (objS != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                    objS = nVar;
                }
            }
            if (objS == coroutine_suspended) {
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
