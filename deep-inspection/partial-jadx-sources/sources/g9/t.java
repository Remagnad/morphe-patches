package g9;

import android.util.Log;
import androidx.lifecycle.CoroutineLiveDataKt;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.TimeoutKt;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class t extends f0 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final f9.b2 f11976k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f11977l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final long f11978m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f11979n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t(String str, f9.b2 b2Var) {
        super("PREDICT_CONTENTS", str);
        gi.k.m(str, "keyword");
        gi.k.m(b2Var, "spotifyRecommendManager");
        this.f11976k = b2Var;
        this.f11977l = "com.spotify.music";
        this.f11978m = CoroutineLiveDataKt.DEFAULT_TIMEOUT;
        this.f11979n = "PredictEngineSpotify";
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object j(t tVar, Continuation continuation) {
        q qVar;
        tVar.getClass();
        if (continuation instanceof q) {
            qVar = (q) continuation;
            int i6 = qVar.f11941j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                qVar.f11941j = i6 - Integer.MIN_VALUE;
            } else {
                qVar = new q(tVar, continuation);
            }
        } else {
            qVar = new q(tVar, continuation);
        }
        Object objFirstOrNull = qVar.f11939h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = qVar.f11941j;
        if (i10 == 0) {
            uh.a.l0(objFirstOrNull);
            f9.b2 b2Var = tVar.f11976k;
            b2Var.getClass();
            Flow flowTake = FlowKt.take(FlowKt.callbackFlow(new f9.z1(b2Var, null)), 1);
            qVar.f11938e = tVar;
            qVar.f11941j = 1;
            objFirstOrNull = FlowKt.firstOrNull(flowTake, qVar);
            if (objFirstOrNull == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            tVar = qVar.f11938e;
            uh.a.l0(objFirstOrNull);
        }
        List list = (List) objFirstOrNull;
        if (list == null) {
            return null;
        }
        Log.i(tVar.f11979n, "getRecommendResult: " + list);
        c9.w0 w0Var = new c9.w0("PREDICT_CONTENTS", tVar.f11733h);
        w0Var.f4271d = list.size();
        w0Var.f4272e.addAll(list);
        if (!(!list.isEmpty())) {
            return w0Var;
        }
        i9.c.f14208e.a("210", tVar.f11977l, "count", String.valueOf(list.size()));
        return w0Var;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // g9.f0
    public final Object g(v vVar, Continuation continuation) {
        r rVar;
        if (continuation instanceof r) {
            rVar = (r) continuation;
            int i6 = rVar.f11955j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                rVar.f11955j = i6 - Integer.MIN_VALUE;
            } else {
                rVar = new r(this, continuation);
            }
        } else {
            rVar = new r(this, continuation);
        }
        Object objWithTimeoutOrNull = rVar.f11953h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = rVar.f11955j;
        if (i10 == 0) {
            uh.a.l0(objWithTimeoutOrNull);
            if (!vVar.d()) {
                return uh.a.O(new c9.v0("PREDICT_CONTENTS", this.f11733h));
            }
            s sVar = new s(this, vVar, null);
            rVar.f11952e = this;
            rVar.f11955j = 1;
            objWithTimeoutOrNull = TimeoutKt.withTimeoutOrNull(this.f11978m, sVar, rVar);
            if (objWithTimeoutOrNull == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            this = rVar.f11952e;
            uh.a.l0(objWithTimeoutOrNull);
        }
        Object v0Var = (c9.w0) objWithTimeoutOrNull;
        if (v0Var == null) {
            v0Var = new c9.v0("PREDICT_CONTENTS", this.f11733h);
        }
        return uh.a.O(v0Var);
    }
}
