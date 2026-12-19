package hd;

import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public StackedWidgetViewModel f13592e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public PackageOperation f13593h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f13594i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ StackedWidgetViewModel f13595j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f13596k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(StackedWidgetViewModel stackedWidgetViewModel, Continuation continuation) {
        super(continuation);
        this.f13595j = stackedWidgetViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f13594i = obj;
        this.f13596k |= Integer.MIN_VALUE;
        return StackedWidgetViewModel.a(this.f13595j, null, this);
    }
}
