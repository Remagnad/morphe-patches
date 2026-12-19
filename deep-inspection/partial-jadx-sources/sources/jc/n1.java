package jc;

import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class n1 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public RunningTaskViewModel f15342e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public yc.g f15343h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f15344i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ RunningTaskViewModel f15345j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f15346k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n1(RunningTaskViewModel runningTaskViewModel, Continuation continuation) {
        super(continuation);
        this.f15345j = runningTaskViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f15344i = obj;
        this.f15346k |= Integer.MIN_VALUE;
        return RunningTaskViewModel.a(this.f15345j, null, this);
    }
}
