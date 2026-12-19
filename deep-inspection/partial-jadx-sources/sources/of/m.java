package of;

import com.honeyspace.ui.common.minusonepage.ResourceData;
import com.honeyspace.ui.honeypots.workspace.presentation.MinusOneEditContent;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f19163e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ MinusOneEditContent f19164h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(MinusOneEditContent minusOneEditContent, Continuation continuation) {
        super(2, continuation);
        this.f19164h = minusOneEditContent;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        m mVar = new m(this.f19164h, continuation);
        mVar.f19163e = obj;
        return mVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        m mVar = (m) create((String) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        mVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        String str = (String) this.f19163e;
        MinusOneEditContent minusOneEditContent = this.f19164h;
        ResourceData resourceData = minusOneEditContent.getResourceData();
        if (gi.k.d(resourceData != null ? MinusOneEditContent.f(resourceData) : null, str)) {
            minusOneEditContent.i(true);
        }
        return mm.n.f17980a;
    }
}
