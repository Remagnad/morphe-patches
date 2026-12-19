package ma;

import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class u0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ApplistViewModel f17692e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f17693h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17694i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f17695j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u0(ApplistViewModel applistViewModel, Continuation continuation) {
        super(continuation);
        this.f17694i = applistViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f17693h = obj;
        this.f17695j |= Integer.MIN_VALUE;
        return this.f17694i.g0(null, null, this);
    }
}
