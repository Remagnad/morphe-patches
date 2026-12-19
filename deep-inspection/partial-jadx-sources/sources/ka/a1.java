package ka;

import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.ui.common.entity.HoneyPot;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class a1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public y1 f16224e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public View f16225h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f16226i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f16227j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ y1 f16228k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a1(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16228k = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        a1 a1Var = new a1(this.f16228k, continuation);
        a1Var.f16227j = obj;
        return a1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((a1) create((ha.e) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        y1 y1Var;
        Object next;
        View view;
        ha.e eVar;
        View view2;
        HoneyPot honeyPot;
        HoneyData honeyData;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f16226i;
        if (i6 == 0) {
            uh.a.l0(obj);
            ha.e eVar2 = (ha.e) this.f16227j;
            y1Var = this.f16228k;
            Iterator<T> it = y1Var.getHoneys().iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
                Honey honey = (Honey) next;
                honeyPot = honey instanceof HoneyPot ? (HoneyPot) honey : null;
            } while (!((honeyPot == null || (honeyData = honeyPot.getHoneyData()) == null || honeyData.getId() != eVar2.c().getId()) ? false : true));
            Honey honey2 = (Honey) next;
            if (honey2 != null && (view = honey2.getView()) != null) {
                LogTagBuildersKt.info(y1Var, "open created folder id: " + eVar2.c().getId());
                this.f16227j = eVar2;
                this.f16224e = y1Var;
                this.f16225h = view;
                this.f16226i = 1;
                if (DelayKt.delay(350L, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                eVar = eVar2;
                view2 = view;
            }
            return mm.n.f17980a;
        }
        if (i6 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        view2 = this.f16225h;
        y1Var = this.f16224e;
        eVar = (ha.e) this.f16227j;
        uh.a.l0(obj);
        ga.c cVar = y1Var.f16424v;
        if (cVar == null) {
            gi.k.Z("applistContainerBinding");
            throw null;
        }
        cVar.f12092h.snapToPage(eVar.d(), 0);
        view2.post(new y0(view2, 1));
        return mm.n.f17980a;
    }
}
