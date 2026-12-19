package dj;

import com.honeyspace.ui.common.Outcome;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public FlowCollector f8963e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Outcome.Companion f8964h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f8965i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ e f8966j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f8967k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(e eVar, Continuation continuation) {
        super(continuation);
        this.f8966j = eVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f8965i = obj;
        this.f8967k |= Integer.MIN_VALUE;
        return this.f8966j.emit(null, this);
    }
}
