package v8;

import com.honeyspace.sdk.source.entity.ComponentKey;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class x extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public i0 f24367e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ComponentKey f24368h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f24369i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ i0 f24370j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f24371k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x(i0 i0Var, Continuation continuation) {
        super(continuation);
        this.f24370j = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f24369i = obj;
        this.f24371k |= Integer.MIN_VALUE;
        return this.f24370j.w(null, this);
    }
}
