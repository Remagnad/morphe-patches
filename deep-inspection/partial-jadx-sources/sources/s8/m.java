package s8;

import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class m extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ p f22054e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f22055h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f22056i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(p pVar, int i6, int i10, Continuation continuation) {
        super(2, continuation);
        this.f22054e = pVar;
        this.f22055h = i6;
        this.f22056i = i10;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new m(this.f22054e, this.f22055h, this.f22056i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        m mVar = (m) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        mVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Iterator it = this.f22054e.f22067l.iterator();
        while (it.hasNext()) {
            ((com.android.wm.shell.splitscreen.g) it.next()).onStagePositionChanged(this.f22055h, this.f22056i);
        }
        return mm.n.f17980a;
    }
}
