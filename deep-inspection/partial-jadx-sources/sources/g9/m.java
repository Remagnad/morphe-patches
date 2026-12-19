package g9;

import android.util.Log;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.channels.ChannelResult;
import kotlinx.coroutines.channels.ProduceKt;
import kotlinx.coroutines.channels.ProducerScope;
import org.json.JSONException;

/* JADX INFO: loaded from: classes.dex */
public final class m extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11870e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f11871h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ p f11872i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(p pVar, Continuation continuation) {
        super(2, continuation);
        this.f11872i = pVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        m mVar = new m(this.f11872i, continuation);
        mVar.f11871h = obj;
        return mVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((m) create((ProducerScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        p pVar = this.f11872i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f11870e;
        if (i6 == 0) {
            uh.a.l0(obj);
            ProducerScope producerScope = (ProducerScope) this.f11871h;
            try {
                ArrayList arrayListJ = p.j(pVar);
                if (arrayListJ != null) {
                    c9.w0 w0Var = new c9.w0("PREDICT_CONTENTS", pVar.f11733h);
                    w0Var.f4272e.addAll(arrayListJ);
                    w0Var.f4275h = pVar.f11920l;
                    Log.d(pVar.f11924p, "predictContents: run");
                    producerScope.mo204trySendJP2dKIU(w0Var);
                    if (!arrayListJ.isEmpty()) {
                        i9.c.f14208e.a("212", pVar.f11919k, "count", String.valueOf(arrayListJ.size()));
                    }
                } else {
                    ChannelResult.m209boximpl(producerScope.mo204trySendJP2dKIU(new c9.v0("PREDICT_CONTENTS", pVar.f11733h)));
                }
            } catch (JSONException e3) {
                Log.d(pVar.f11924p, "predictContents: exception: " + e3);
                producerScope.mo204trySendJP2dKIU(new c9.v0("PREDICT_CONTENTS", pVar.f11733h));
            }
            f9.y1 y1Var = f9.y1.f10790l;
            this.f11870e = 1;
            if (ProduceKt.awaitClose(producerScope, y1Var, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
