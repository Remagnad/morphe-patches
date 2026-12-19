package g9;

import androidx.lifecycle.CoroutineLiveDataKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.TimeoutKt;

/* JADX INFO: loaded from: classes.dex */
public final class q2 extends f0 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final f9.l0 f11949k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f11950l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f11951m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q2(String str, f9.l0 l0Var) {
        super("com.netflix.mediaclient", str);
        gi.k.m(str, "keyword");
        gi.k.m(l0Var, "netflixManager");
        this.f11949k = l0Var;
        this.f11950l = "SearchEngineNetflix";
        this.f11951m = "com.netflix.mediaclient";
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // g9.f0
    public final Object g(v vVar, Continuation continuation) {
        m2 m2Var;
        if (continuation instanceof m2) {
            m2Var = (m2) continuation;
            int i6 = m2Var.f11879j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                m2Var.f11879j = i6 - Integer.MIN_VALUE;
            } else {
                m2Var = new m2(this, continuation);
            }
        } else {
            m2Var = new m2(this, continuation);
        }
        Object objWithTimeoutOrNull = m2Var.f11877h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = m2Var.f11879j;
        if (i10 == 0) {
            uh.a.l0(objWithTimeoutOrNull);
            n2 n2Var = new n2(this, null);
            m2Var.f11876e = this;
            m2Var.f11879j = 1;
            objWithTimeoutOrNull = TimeoutKt.withTimeoutOrNull(CoroutineLiveDataKt.DEFAULT_TIMEOUT, n2Var, m2Var);
            if (objWithTimeoutOrNull == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            this = m2Var.f11876e;
            uh.a.l0(objWithTimeoutOrNull);
        }
        Object v0Var = (c9.w0) objWithTimeoutOrNull;
        if (v0Var == null) {
            v0Var = new c9.v0("com.netflix.mediaclient", this.f11733h);
        }
        return uh.a.O(v0Var);
    }
}
