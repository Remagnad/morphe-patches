package aj;

import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.Item;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Item f480e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f481h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ n f482i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f483j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(n nVar, Continuation continuation) {
        super(continuation);
        this.f482i = nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f481h = obj;
        this.f483j |= Integer.MIN_VALUE;
        return n.h(this.f482i, null, this);
    }
}
