package jc;

import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendFunction;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class r extends kotlin.jvm.internal.j implements um.e, SuspendFunction {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f15374e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(int i6, HotseatViewModel hotseatViewModel) {
        super(2, hotseatViewModel, HotseatViewModel.class, "handlePackageEvent", "handlePackageEvent(Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;");
        this.f15374e = i6;
        if (i6 != 1) {
        } else {
            super(2, hotseatViewModel, HotseatViewModel.class, "handlePackageEvent", "handlePackageEvent(Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;");
        }
    }

    public final Object a(PackageOperation packageOperation, Continuation continuation) {
        switch (this.f15374e) {
            case 0:
                break;
            default:
                break;
        }
        return HotseatViewModel.m((HotseatViewModel) this.receiver, packageOperation, continuation);
    }

    @Override // um.e
    public final /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
        switch (this.f15374e) {
            case 0:
                break;
            default:
                break;
        }
        return a((PackageOperation) obj, (Continuation) obj2);
    }
}
