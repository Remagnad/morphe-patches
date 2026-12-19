package h8;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class c3 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public g3 f12817e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public kotlin.jvm.internal.z f12818h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f12819i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ g3 f12820j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f12821k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c3(g3 g3Var, Continuation continuation) {
        super(continuation);
        this.f12820j = g3Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f12819i = obj;
        this.f12821k |= Integer.MIN_VALUE;
        return this.f12820j.createSpace(this);
    }
}
