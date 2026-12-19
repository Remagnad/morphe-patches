package hc;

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
public final class h1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13319e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f13320h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ q1 f13321i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h1(q1 q1Var, Continuation continuation) {
        super(2, continuation);
        this.f13321i = q1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        h1 h1Var = new h1(this.f13321i, continuation);
        h1Var.f13320h = obj;
        return h1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h1) create((mm.f) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object obj2;
        View view;
        View view2;
        HoneyData honeyData;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13319e;
        if (i6 == 0) {
            uh.a.l0(obj);
            mm.f fVar = (mm.f) this.f13320h;
            q1 q1Var = this.f13321i;
            Iterator<T> it = q1Var.getHoneys().iterator();
            while (true) {
                obj2 = null;
                if (!it.hasNext()) {
                    break;
                }
                Object next = it.next();
                Honey honey = (Honey) next;
                HoneyPot honeyPot = honey instanceof HoneyPot ? (HoneyPot) honey : null;
                boolean z2 = false;
                if (honeyPot != null && (honeyData = honeyPot.getHoneyData()) != null && honeyData.getId() == ((fc.i) fVar.f17966e).b().getId()) {
                    z2 = true;
                }
                if (z2) {
                    obj2 = next;
                    break;
                }
            }
            Honey honey2 = (Honey) obj2;
            if (honey2 != null && (view = honey2.getView()) != null) {
                LogTagBuildersKt.info(q1Var, "open created folder id: " + ((fc.i) fVar.f17966e).b().getId());
                long jLongValue = ((Number) fVar.f17967h).longValue();
                this.f13320h = view;
                this.f13319e = 1;
                if (DelayKt.delay(jLongValue, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                view2 = view;
            }
            return mm.n.f17980a;
        }
        if (i6 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        view2 = (View) this.f13320h;
        uh.a.l0(obj);
        view2.post(new ka.y0(view2, 2));
        return mm.n.f17980a;
    }
}
