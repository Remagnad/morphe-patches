package g1;

import java.io.Serializable;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class e extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Serializable f11452e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Iterator f11453h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f11454i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ qh.a f11455j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f11456k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(qh.a aVar, Continuation continuation) {
        super(continuation);
        this.f11455j = aVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11454i = obj;
        this.f11456k |= Integer.MIN_VALUE;
        return qh.a.q(this.f11455j, null, null, this);
    }
}
