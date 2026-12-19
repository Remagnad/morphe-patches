package g9;

import androidx.lifecycle.CoroutineLiveDataKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.TimeoutKt;

/* JADX INFO: loaded from: classes.dex */
public final class l extends f0 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final f9.l0 f11847k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final long f11848l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f11849m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f11850n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(String str, f9.l0 l0Var) {
        super("PREDICT_CONTENTS", str);
        gi.k.m(str, "keyword");
        gi.k.m(l0Var, "netflixManager");
        this.f11847k = l0Var;
        this.f11848l = CoroutineLiveDataKt.DEFAULT_TIMEOUT;
        this.f11849m = "com.netflix.mediaclient";
        this.f11850n = "PredictEngineNetflix";
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // g9.f0
    public final Object g(v vVar, Continuation continuation) {
        j jVar;
        if (continuation instanceof j) {
            jVar = (j) continuation;
            int i6 = jVar.f11795j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                jVar.f11795j = i6 - Integer.MIN_VALUE;
            } else {
                jVar = new j(this, continuation);
            }
        } else {
            jVar = new j(this, continuation);
        }
        Object objWithTimeoutOrNull = jVar.f11793h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = jVar.f11795j;
        if (i10 == 0) {
            uh.a.l0(objWithTimeoutOrNull);
            if (!vVar.d()) {
                return uh.a.O(new c9.v0("PREDICT_CONTENTS", this.f11733h));
            }
            k kVar = new k(this, vVar, null);
            jVar.f11792e = this;
            jVar.f11795j = 1;
            objWithTimeoutOrNull = TimeoutKt.withTimeoutOrNull(this.f11848l, kVar, jVar);
            if (objWithTimeoutOrNull == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            this = jVar.f11792e;
            uh.a.l0(objWithTimeoutOrNull);
        }
        Object v0Var = (c9.w0) objWithTimeoutOrNull;
        if (v0Var == null) {
            v0Var = new c9.v0("PREDICT_CONTENTS", this.f11733h);
        }
        return uh.a.O(v0Var);
    }
}
