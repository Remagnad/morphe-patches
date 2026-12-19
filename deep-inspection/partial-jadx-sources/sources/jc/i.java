package jc;

import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public HotseatViewModel f15284e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f15285h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public fc.i f15286i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f15287j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15288k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f15289l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(HotseatViewModel hotseatViewModel, Continuation continuation) {
        super(continuation);
        this.f15288k = hotseatViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f15287j = obj;
        this.f15289l |= Integer.MIN_VALUE;
        return HotseatViewModel.c(this.f15288k, 0, null, this);
    }
}
