package s9;

import android.content.Context;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class t extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public i0 f22277e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Context f22278h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public c9.w0 f22279i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f22280j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ i0 f22281k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f22282l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t(i0 i0Var, Continuation continuation) {
        super(continuation);
        this.f22281k = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f22280j = obj;
        this.f22282l |= Integer.MIN_VALUE;
        return this.f22281k.e(null, null, this);
    }
}
