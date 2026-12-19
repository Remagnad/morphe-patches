package jc;

import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public HotseatViewModel f15222e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public fc.i f15223h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Iterator f15224i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f15225j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15226k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f15227l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(HotseatViewModel hotseatViewModel, Continuation continuation) {
        super(continuation);
        this.f15226k = hotseatViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f15225j = obj;
        this.f15227l |= Integer.MIN_VALUE;
        return this.f15226k.r(null, this);
    }
}
