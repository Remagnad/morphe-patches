package h8;

import android.content.Context;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class a3 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public g3 f12804e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Context f12805h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f12806i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ g3 f12807j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f12808k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a3(g3 g3Var, Continuation continuation) {
        super(continuation);
        this.f12807j = g3Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f12806i = obj;
        this.f12808k |= Integer.MIN_VALUE;
        return this.f12807j.createHoneyList(null, null, null, this);
    }
}
