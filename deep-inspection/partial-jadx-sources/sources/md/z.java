package md;

import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class z extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Iterator f17861e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f17862h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ a0 f17863i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f17864j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z(a0 a0Var, Continuation continuation) {
        super(continuation);
        this.f17863i = a0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f17862h = obj;
        this.f17864j |= Integer.MIN_VALUE;
        return this.f17863i.d(this);
    }
}
