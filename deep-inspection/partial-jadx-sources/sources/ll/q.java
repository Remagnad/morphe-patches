package ll;

import com.honeyspace.sdk.source.entity.OverviewEvent;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public r f17304e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public OverviewEvent f17305h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f17306i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ r f17307j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f17308k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(r rVar, Continuation continuation) {
        super(continuation);
        this.f17307j = rVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f17306i = obj;
        this.f17308k |= Integer.MIN_VALUE;
        return this.f17307j.emit(null, this);
    }
}
