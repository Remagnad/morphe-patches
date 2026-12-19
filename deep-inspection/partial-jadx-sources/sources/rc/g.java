package rc;

import android.content.Intent;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.jvm.internal.z;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public h f21621e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public z f21622h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public z f21623i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Intent f21624j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f21625k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ h f21626l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f21627m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(h hVar, Continuation continuation) {
        super(continuation);
        this.f21626l = hVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f21625k = obj;
        this.f21627m |= Integer.MIN_VALUE;
        return h.a(this.f21626l, null, this);
    }
}
