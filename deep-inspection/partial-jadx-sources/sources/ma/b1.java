package ma;

import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendFunction;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class b1 extends kotlin.jvm.internal.j implements um.e, SuspendFunction {
    public b1(Object obj) {
        super(2, obj, ApplistViewModel.class, "handlePackageEvent", "handlePackageEvent(Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;");
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ApplistViewModel.f((ApplistViewModel) this.receiver, (PackageOperation) obj, (Continuation) obj2);
    }
}
