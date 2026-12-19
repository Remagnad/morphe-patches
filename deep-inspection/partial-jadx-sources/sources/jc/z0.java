package jc;

import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class z0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public HotseatViewModel f15447e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public DisplayType f15448h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f15449i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public fc.i f15450j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public AppItem f15451k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f15452l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public /* synthetic */ Object f15453m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15454n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f15455o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z0(HotseatViewModel hotseatViewModel, Continuation continuation) {
        super(continuation);
        this.f15454n = hotseatViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f15453m = obj;
        this.f15455o |= Integer.MIN_VALUE;
        return HotseatViewModel.p(this.f15454n, 0, null, this);
    }
}
