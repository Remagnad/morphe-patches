package jj;

import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.ui.common.ModelFeature;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import dj.y;
import java.util.LinkedHashMap;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15654e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeViewModel f15655h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f15656i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f15657j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeItem f15658k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(AppsEdgeViewModel appsEdgeViewModel, int i6, int i10, AppsEdgeItem appsEdgeItem, Continuation continuation) {
        super(2, continuation);
        this.f15655h = appsEdgeViewModel;
        this.f15656i = i6;
        this.f15657j = i10;
        this.f15658k = appsEdgeItem;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d(this.f15655h, this.f15656i, this.f15657j, this.f15658k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:20:0x005e  */
    /* JADX WARN: Code duplicated, block: B:22:0x0066  */
    /* JADX WARN: Code duplicated, block: B:24:0x006e  */
    /* JADX WARN: Code duplicated, block: B:25:0x0071  */
    /* JADX WARN: Code duplicated, block: B:26:0x0074  */
    /* JADX WARN: Code duplicated, block: B:28:0x007c  */
    /* JADX WARN: Code duplicated, block: B:30:0x0084  */
    /* JADX WARN: Code duplicated, block: B:31:0x0087  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        String str;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15654e;
        AppsEdgeViewModel appsEdgeViewModel = this.f15655h;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            SALoggingUtils sALoggingUtils = SALoggingUtils.INSTANCE;
            if (((Boolean) appsEdgeViewModel.f7781u.getValue()).booleanValue()) {
                if (ModelFeature.Companion.isFoldModel()) {
                    boolean z2 = ki.c.f16551a;
                    if (ki.b.a()) {
                        str = "EG_201_S1";
                    } else {
                        str = "EG_201";
                    }
                } else {
                    str = "EG_201";
                }
            } else if (ModelFeature.Companion.isFoldModel()) {
                boolean z3 = ki.c.f16551a;
                if (ki.b.a()) {
                    str = "EG_202_S1";
                } else {
                    str = "EG_202";
                }
            } else {
                str = "EG_202";
            }
            sALoggingUtils.sendEvent(str, (12 & 2) != 0 ? "" : "EG_2074", (12 & 4) == 0 ? null : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : null);
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        fj.a aVar = appsEdgeViewModel.f7768h;
        this.f15654e = 1;
        obj = ((y) aVar).c(this.f15656i, this.f15657j, this.f15658k, this);
        if (obj == coroutine_suspended) {
            return coroutine_suspended;
        }
        int iIntValue = ((Number) obj).intValue();
        if (iIntValue != -1) {
            MutableSharedFlow mutableSharedFlow = appsEdgeViewModel.P;
            Integer numBoxInt = Boxing.boxInt(iIntValue);
            this.f15654e = 2;
            if (mutableSharedFlow.emit(numBoxInt, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            SALoggingUtils sALoggingUtils2 = SALoggingUtils.INSTANCE;
            if (((Boolean) appsEdgeViewModel.f7781u.getValue()).booleanValue()) {
                if (ModelFeature.Companion.isFoldModel()) {
                    boolean z9 = ki.c.f16551a;
                    if (ki.b.a()) {
                        str = "EG_201_S1";
                    } else {
                        str = "EG_201";
                    }
                } else {
                    str = "EG_201";
                }
            } else if (ModelFeature.Companion.isFoldModel()) {
                boolean z10 = ki.c.f16551a;
                if (ki.b.a()) {
                    str = "EG_202_S1";
                } else {
                    str = "EG_202";
                }
            } else {
                str = "EG_202";
            }
            sALoggingUtils2.sendEvent(str, (12 & 2) != 0 ? "" : "EG_2074", (12 & 4) == 0 ? null : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : null);
        }
        return mm.n.f17980a;
    }
}
