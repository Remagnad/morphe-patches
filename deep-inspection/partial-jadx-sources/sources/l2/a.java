package l2;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes.dex */
public final class a extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public b f16667e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public FlowCollector f16668h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public androidx.picker.features.observable.e f16669i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f16670j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ b f16671k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f16672l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(b bVar, Continuation continuation) {
        super(continuation);
        this.f16671k = bVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f16670j = obj;
        this.f16672l |= Integer.MIN_VALUE;
        return this.f16671k.collect(null, this);
    }
}
