package jc;

import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public HotseatViewModel f15296e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f15297h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15298i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f15299j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(HotseatViewModel hotseatViewModel, Continuation continuation) {
        super(continuation);
        this.f15298i = hotseatViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f15297h = obj;
        this.f15299j |= Integer.MIN_VALUE;
        return HotseatViewModel.d(this.f15298i, this);
    }
}
