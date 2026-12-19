package h8;

import com.honeyspace.sdk.HoneySpace;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class s2 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public kotlin.jvm.internal.z f12856e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public HoneySpace f12857h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public kotlin.jvm.internal.z f12858i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f12859j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ y2 f12860k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f12861l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s2(y2 y2Var, Continuation continuation) {
        super(continuation);
        this.f12860k = y2Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f12859j = obj;
        this.f12861l |= Integer.MIN_VALUE;
        return y2.a(this.f12860k, 0, this);
    }
}
