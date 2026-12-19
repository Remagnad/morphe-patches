package eb;

import java.util.Collection;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public o0 f9343e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Collection f9344h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Iterator f9345i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Collection f9346j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f9347k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f9348l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ o0 f9349m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f9350n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(o0 o0Var, Continuation continuation) {
        super(continuation);
        this.f9349m = o0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f9348l = obj;
        this.f9350n |= Integer.MIN_VALUE;
        return this.f9349m.l(null, false, this);
    }
}
