package g9;

import android.util.Log;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes.dex */
public final class r1 implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ u1 f11958e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.z f11959h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ v f11960i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ CoroutineScope f11961j;

    public r1(u1 u1Var, kotlin.jvm.internal.z zVar, v vVar, CoroutineScope coroutineScope) {
        this.f11958e = u1Var;
        this.f11959h = zVar;
        this.f11960i = vVar;
        this.f11961j = coroutineScope;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // kotlinx.coroutines.flow.FlowCollector
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public final Object emit(mm.f fVar, Continuation continuation) {
        q1 q1Var;
        r1 r1Var;
        kotlin.jvm.internal.z zVar;
        if (continuation instanceof q1) {
            q1Var = (q1) continuation;
            int i6 = q1Var.f11948k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                q1Var.f11948k = i6 - Integer.MIN_VALUE;
            } else {
                q1Var = new q1(this, continuation);
            }
        } else {
            q1Var = new q1(this, continuation);
        }
        Object objJ = q1Var.f11946i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = q1Var.f11948k;
        if (i10 == 0) {
            uh.a.l0(objJ);
            u1 u1Var = this.f11958e;
            if (gi.k.d(u1Var.f11733h, fVar.f17966e)) {
                List list = (List) fVar.f17967h;
                q1Var.f11944e = this;
                kotlin.jvm.internal.z zVar2 = this.f11959h;
                q1Var.f11945h = zVar2;
                q1Var.f11948k = 1;
                objJ = u1.j(u1Var, this.f11960i, list, q1Var);
                if (objJ == coroutine_suspended) {
                    return coroutine_suspended;
                }
                r1Var = this;
                zVar = zVar2;
            } else {
                Log.i(u1Var.f12000p, "queryImpl: not query for " + ((String) fVar.f17966e).length() + " " + u1Var.f11733h.length());
            }
            return mm.n.f17980a;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        zVar = q1Var.f11945h;
        r1Var = q1Var.f11944e;
        uh.a.l0(objJ);
        zVar.f16619e = objJ;
        CoroutineScopeKt.cancel$default(r1Var.f11961j, null, 1, null);
        return mm.n.f17980a;
    }
}
