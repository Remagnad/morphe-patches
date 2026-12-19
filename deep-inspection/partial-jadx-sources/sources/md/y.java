package md;

import java.util.Iterator;
import java.util.Set;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class y extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public a0 f17853e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Set f17854h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Set f17855i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Set f17856j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Iterator f17857k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f17858l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ a0 f17859m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f17860n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y(a0 a0Var, Continuation continuation) {
        super(continuation);
        this.f17859m = a0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f17858l = obj;
        this.f17860n |= Integer.MIN_VALUE;
        return this.f17859m.e(null, null, this);
    }
}
