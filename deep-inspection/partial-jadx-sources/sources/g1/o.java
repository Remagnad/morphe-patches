package g1;

import kotlin.coroutines.CoroutineContext;
import kotlinx.coroutines.CompletableDeferred;

/* JADX INFO: loaded from: classes.dex */
public final class o extends p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final um.e f11517a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final CompletableDeferred f11518b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final l0 f11519c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final CoroutineContext f11520d;

    public o(um.e eVar, CompletableDeferred completableDeferred, l0 l0Var, CoroutineContext coroutineContext) {
        gi.k.m(completableDeferred, "ack");
        gi.k.m(coroutineContext, "callerContext");
        this.f11517a = eVar;
        this.f11518b = completableDeferred;
        this.f11519c = l0Var;
        this.f11520d = coroutineContext;
    }
}
