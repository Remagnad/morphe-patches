package di;

import com.samsung.app.honeyspace.edge.appsedge.app.bnr.AppsEdgeBRReceiver;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public AppsEdgeBRReceiver f8871e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f8872h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeBRReceiver f8873i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f8874j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(AppsEdgeBRReceiver appsEdgeBRReceiver, Continuation continuation) {
        super(continuation);
        this.f8873i = appsEdgeBRReceiver;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f8872h = obj;
        this.f8874j |= Integer.MIN_VALUE;
        return AppsEdgeBRReceiver.b(this.f8873i, null, this);
    }
}
