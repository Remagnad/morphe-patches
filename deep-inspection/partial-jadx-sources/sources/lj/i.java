package lj;

import com.honeyspace.sdk.source.entity.ComponentKey;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ m f17155e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ComponentKey f17156h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(m mVar, ComponentKey componentKey, Continuation continuation) {
        super(2, continuation);
        this.f17155e = mVar;
        this.f17156h = componentKey;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new i(this.f17155e, this.f17156h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((i) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        ArrayList arrayList = new ArrayList();
        arrayList.add(this.f17156h);
        m mVar = this.f17155e;
        m.c(mVar, arrayList, true);
        return mVar.f17187p;
    }
}
