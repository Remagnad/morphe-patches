package jc;

import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class t extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public kotlin.jvm.internal.z f15402e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f15403h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15404i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f15405j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t(HotseatViewModel hotseatViewModel, Continuation continuation) {
        super(continuation);
        this.f15404i = hotseatViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f15403h = obj;
        this.f15405j |= Integer.MIN_VALUE;
        return this.f15404i.H(0, this);
    }
}
