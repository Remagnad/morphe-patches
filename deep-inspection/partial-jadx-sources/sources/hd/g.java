package hd;

import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendFunction;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class g extends kotlin.jvm.internal.j implements um.e, SuspendFunction {
    public g(StackedWidgetViewModel stackedWidgetViewModel) {
        super(2, stackedWidgetViewModel, StackedWidgetViewModel.class, "handlePackageEvent", "handlePackageEvent(Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;");
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return StackedWidgetViewModel.a((StackedWidgetViewModel) this.receiver, (PackageOperation) obj, (Continuation) obj2);
    }
}
