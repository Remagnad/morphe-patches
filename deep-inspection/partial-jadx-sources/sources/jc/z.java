package jc;

import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class z extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public HotseatViewModel f15442e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public PackageOperation f15443h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f15444i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15445j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f15446k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z(HotseatViewModel hotseatViewModel, Continuation continuation) {
        super(continuation);
        this.f15445j = hotseatViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f15444i = obj;
        this.f15446k |= Integer.MIN_VALUE;
        return HotseatViewModel.m(this.f15445j, null, this);
    }
}
