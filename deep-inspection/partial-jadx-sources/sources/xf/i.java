package xf;

import android.os.Bundle;
import android.os.Trace;
import android.view.ViewGroup;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.MainCoroutineDispatcher;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f25667e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ p f25668h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ byte[] f25669i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ ViewGroup f25670j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Bundle f25671k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(p pVar, byte[] bArr, ViewGroup viewGroup, Bundle bundle, Continuation continuation) {
        super(2, continuation);
        this.f25668h = pVar;
        this.f25669i = bArr;
        this.f25670j = viewGroup;
        this.f25671k = bundle;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new i(this.f25668h, this.f25669i, this.f25670j, this.f25671k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((i) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f25667e;
        if (i6 == 0) {
            uh.a.l0(obj);
            float f10 = p.f25695n;
            p pVar = this.f25668h;
            pVar.getClass();
            try {
                Trace.beginSection("fillDefaultData");
                pVar.f25696e.fillDefaultData();
                Trace.endSection();
                MainCoroutineDispatcher main = Dispatchers.getMain();
                h hVar = new h(this.f25668h, this.f25669i, this.f25670j, this.f25671k, null);
                this.f25667e = 1;
                if (BuildersKt.withContext(main, hVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } catch (Throwable th2) {
                Trace.endSection();
                throw th2;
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
