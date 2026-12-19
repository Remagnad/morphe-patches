package ma;

import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class p0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f17656e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17657h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f17658i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p0(ApplistViewModel applistViewModel, Continuation continuation) {
        super(continuation);
        this.f17657h = applistViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f17656e = obj;
        this.f17658i |= Integer.MIN_VALUE;
        return ApplistViewModel.g(this.f17657h, null, null, this);
    }
}
