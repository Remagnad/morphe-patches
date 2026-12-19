package xf;

import android.os.Bundle;
import android.view.ViewGroup;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f25662e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ p f25663h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ byte[] f25664i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ ViewGroup f25665j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Bundle f25666k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(p pVar, byte[] bArr, ViewGroup viewGroup, Bundle bundle, Continuation continuation) {
        super(2, continuation);
        this.f25663h = pVar;
        this.f25664i = bArr;
        this.f25665j = viewGroup;
        this.f25666k = bundle;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new h(this.f25663h, this.f25664i, this.f25665j, this.f25666k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f25662e;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f25662e = 1;
            float f10 = p.f25695n;
            if (this.f25663h.c(this.f25665j, this.f25664i, this.f25666k, this) == coroutine_suspended) {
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
