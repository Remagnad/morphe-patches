package jc;

import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public HotseatViewModel f15258e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f15259h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f15260i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15261j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f15262k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(HotseatViewModel hotseatViewModel, Continuation continuation) {
        super(continuation);
        this.f15261j = hotseatViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f15260i = obj;
        this.f15262k |= Integer.MIN_VALUE;
        return HotseatViewModel.b(this.f15261j, 0, null, null, this);
    }
}
