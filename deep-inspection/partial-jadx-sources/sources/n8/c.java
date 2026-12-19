package n8;

import android.content.IntentFilter;
import androidx.fragment.app.y;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.omc.OpenMarketCustomizationOperator;
import com.honeyspace.sdk.NaviMode;
import f.h0;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class c extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f18097e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ e f18098h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(e eVar, Continuation continuation) {
        super(2, continuation);
        this.f18098h = eVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new c(this.f18098h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:20:0x0076 A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f18097e;
        e eVar = this.f18098h;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else if (i6 == 2) {
                uh.a.l0(obj);
                b bVar = new b(0, eVar);
                eVar.getClass();
                h0 h0Var = new h0(4, bVar);
                IntentFilter intentFilter = new IntentFilter(eVar.f18104j);
                intentFilter.addDataScheme(OpenMarketCustomizationOperator.OMC_COLS_PACKAGE);
                intentFilter.addDataSchemeSpecificPart("android", 0);
                eVar.f18102h.registerReceiver(h0Var, intentFilter, 2);
                this.f18097e = 3;
                if (DelayKt.awaitCancellation(this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            throw new y();
        }
        uh.a.l0(obj);
        this.f18097e = 1;
        if (DelayKt.delay(1000L, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        LogTagBuildersKt.info(eVar, "naviMode monitor start");
        MutableStateFlow mutableStateFlow = eVar.f18106l;
        NaviMode naviModeA = e.a(eVar);
        this.f18097e = 2;
        if (mutableStateFlow.emit(naviModeA, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        b bVar2 = new b(0, eVar);
        eVar.getClass();
        h0 h0Var2 = new h0(4, bVar2);
        IntentFilter intentFilter2 = new IntentFilter(eVar.f18104j);
        intentFilter2.addDataScheme(OpenMarketCustomizationOperator.OMC_COLS_PACKAGE);
        intentFilter2.addDataSchemeSpecificPart("android", 0);
        eVar.f18102h.registerReceiver(h0Var2, intentFilter2, 2);
        this.f18097e = 3;
        if (DelayKt.awaitCancellation(this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        throw new y();
    }
}
