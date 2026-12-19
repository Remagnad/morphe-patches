package jj;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import dj.y;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15647e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeViewModel f15648h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f15649i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f15650j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeItem f15651k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(AppsEdgeViewModel appsEdgeViewModel, int i6, int i10, AppsEdgeItem appsEdgeItem, Continuation continuation) {
        super(2, continuation);
        this.f15648h = appsEdgeViewModel;
        this.f15649i = i6;
        this.f15650j = i10;
        this.f15651k = appsEdgeItem;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b(this.f15648h, this.f15649i, this.f15650j, this.f15651k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        ui.i iVar;
        Object objW0;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15647e;
        mm.n nVar = mm.n.f17980a;
        if (i6 == 0) {
            uh.a.l0(obj);
            fj.a aVar = this.f15648h.f7768h;
            int i10 = this.f15649i;
            int i11 = this.f15650j;
            this.f15647e = 1;
            y yVar = (y) aVar;
            AppsEdgeItem appsEdgeItem = this.f15651k;
            if (appsEdgeItem != null) {
                ui.i itemData = yVar.f9076l.getItemData(appsEdgeItem);
                if (appsEdgeItem.getItem().getId() != -1 && itemData != null) {
                    itemData.f24123a = appsEdgeItem.getItem().getId();
                }
                iVar = itemData;
            } else {
                iVar = null;
            }
            ti.w wVar = yVar.f9074j;
            wVar.getClass();
            LogTagBuildersKt.info(wVar, "addItemToFolder : item=" + iVar + " " + i10 + " -> " + i11);
            if (i10 == i11) {
                objW0 = nVar;
            } else {
                objW0 = tm.a.w0(wVar.f23224i, new ti.f(wVar, i11, iVar, i10, null), this);
            }
            if (objW0 != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                objW0 = nVar;
            }
            if (objW0 == coroutine_suspended) {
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
