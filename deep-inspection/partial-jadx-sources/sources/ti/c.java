package ti;

import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.Item;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Item f23087e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public w f23088h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f23089i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ w f23090j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f23091k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(w wVar, Continuation continuation) {
        super(continuation);
        this.f23090j = wVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f23089i = obj;
        this.f23091k |= Integer.MIN_VALUE;
        return this.f23090j.d(null, this);
    }
}
