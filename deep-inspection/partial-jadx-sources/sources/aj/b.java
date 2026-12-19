package aj;

import java.util.Collection;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public c f455e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public n f456h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Collection f457i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Iterator f458j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f459k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ c f460l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f461m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(c cVar, Continuation continuation) {
        super(continuation);
        this.f460l = cVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f459k = obj;
        this.f461m |= Integer.MIN_VALUE;
        return this.f460l.emit(null, this);
    }
}
