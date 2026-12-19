package ie;

import com.honeyspace.sdk.source.entity.OverviewEvent;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class y extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public OverviewEvent f14522e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public TaskListViewModel f14523h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f14524i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ z f14525j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f14526k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y(z zVar, Continuation continuation) {
        super(continuation);
        this.f14525j = zVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f14524i = obj;
        this.f14526k |= Integer.MIN_VALUE;
        return this.f14525j.emit(null, this);
    }
}
