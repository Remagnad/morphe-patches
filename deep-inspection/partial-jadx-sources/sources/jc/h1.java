package jc;

import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class h1 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public HotseatViewModel f15279e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public AppItem f15280h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f15281i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15282j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f15283k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h1(HotseatViewModel hotseatViewModel, Continuation continuation) {
        super(continuation);
        this.f15282j = hotseatViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f15281i = obj;
        this.f15283k |= Integer.MIN_VALUE;
        return this.f15282j.i0(null, this);
    }
}
