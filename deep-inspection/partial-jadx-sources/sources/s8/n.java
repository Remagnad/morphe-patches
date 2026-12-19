package s8;

import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class n extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ p f22057e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f22058h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f22059i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ boolean f22060j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(p pVar, int i6, int i10, boolean z2, Continuation continuation) {
        super(2, continuation);
        this.f22057e = pVar;
        this.f22058h = i6;
        this.f22059i = i10;
        this.f22060j = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new n(this.f22057e, this.f22058h, this.f22059i, this.f22060j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        n nVar = (n) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar2 = mm.n.f17980a;
        nVar.invokeSuspend(nVar2);
        return nVar2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Iterator it = this.f22057e.f22067l.iterator();
        while (it.hasNext()) {
            ((com.android.wm.shell.splitscreen.g) it.next()).onTaskStageChanged(this.f22058h, this.f22059i, this.f22060j);
        }
        return mm.n.f17980a;
    }
}
