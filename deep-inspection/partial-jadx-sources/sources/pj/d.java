package pj;

import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.ModelFeature;
import com.samsung.app.honeyspace.edge.appsedge.ui.setting.viewmodel.AvailableListViewModel;
import gi.k;
import java.util.LinkedHashMap;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import lj.j;
import lj.m;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20396e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AvailableListViewModel f20397h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ IconItem f20398i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(AvailableListViewModel availableListViewModel, IconItem iconItem, Continuation continuation) {
        super(2, continuation);
        this.f20397h = availableListViewModel;
        this.f20398i = iconItem;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d(this.f20397h, this.f20398i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:18:0x006c  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        String str;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20396e;
        n nVar = n.f17980a;
        if (i6 == 0) {
            uh.a.l0(obj);
            AvailableListViewModel availableListViewModel = this.f20397h;
            lj.a aVar = availableListViewModel.f7788h;
            IconItem iconItem = this.f20398i;
            k.k(iconItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            ComponentKey component = ((AppItem) iconItem).getComponent();
            m mVar = (m) aVar;
            mVar.getClass();
            k.m(component, "component");
            availableListViewModel.h(FlowKt.flow(new j(mVar, component, null)));
            MutableSharedFlow event = HoneySharedDataKt.getEvent(availableListViewModel.f7789i, "AddFavorite");
            if (event != null) {
                this.f20396e = 1;
                if (event.emit(nVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        SALoggingUtils sALoggingUtils = SALoggingUtils.INSTANCE;
        if (ModelFeature.Companion.isFoldModel()) {
            boolean z2 = ki.c.f16551a;
            if (ki.b.a()) {
                str = "EG_202_S1";
            } else {
                str = "EG_202";
            }
        } else {
            str = "EG_202";
        }
        sALoggingUtils.sendEvent(str, (12 & 2) != 0 ? "" : "EG_2071", (12 & 4) == 0 ? null : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : null);
        return nVar;
    }
}
