package jc;

import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public HotseatViewModel f15311e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f15312h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f15313i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f15314j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15315k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f15316l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(HotseatViewModel hotseatViewModel, Continuation continuation) {
        super(continuation);
        this.f15315k = hotseatViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f15314j = obj;
        this.f15316l |= Integer.MIN_VALUE;
        return HotseatViewModel.e(this.f15315k, null, this);
    }
}
