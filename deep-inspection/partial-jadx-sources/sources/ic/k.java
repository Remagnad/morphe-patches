package ic;

import android.graphics.Point;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public o f14249e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f14250h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f14251i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ o f14252j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f14253k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(o oVar, int i6, Continuation continuation) {
        super(2, continuation);
        this.f14252j = oVar;
        this.f14253k = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new k(this.f14252j, this.f14253k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((k) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        o oVar;
        long j10;
        o oVar2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f14251i;
        if (i6 != 0) {
            if (i6 == 1) {
                j10 = this.f14250h;
                o oVar3 = this.f14249e;
                uh.a.l0(obj);
                oVar = oVar3;
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                oVar2 = this.f14249e;
                uh.a.l0(obj);
            }
            oVar2.f14271p = null;
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        oVar = this.f14252j;
        DragInfo dragInfo = oVar.f14273r;
        if (dragInfo != null) {
            BaseItem item = dragInfo.getDragItems().get(0).getItem();
            HotseatCellLayout hotseatCellLayout = oVar.f14263h;
            int i10 = this.f14253k;
            HotseatCellLayout.s(hotseatCellLayout, i10, item, 12);
            if (!oVar.f14266k) {
                hotseatCellLayout.v(i10);
            }
            oVar.f14269n = i10;
            if (hotseatCellLayout.f()) {
                j10 = 0;
            } else {
                this.f14249e = oVar;
                this.f14250h = 100L;
                this.f14251i = 1;
                if (DelayKt.delay(100L, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                j10 = 100;
            }
        }
        return mm.n.f17980a;
        oVar.f14263h.d(new Point(oVar.f14269n, 0));
        this.f14249e = oVar;
        this.f14251i = 2;
        if (DelayKt.delay(400 - j10, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        oVar2 = oVar;
        oVar2.f14271p = null;
        return mm.n.f17980a;
    }
}
