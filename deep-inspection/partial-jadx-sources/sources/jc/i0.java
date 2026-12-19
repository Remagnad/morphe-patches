package jc;

import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class i0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15290e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i0(HotseatViewModel hotseatViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15290e = hotseatViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new i0(this.f15290e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        i0 i0Var = (i0) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        i0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        HotseatViewModel hotseatViewModel = this.f15290e;
        if (hotseatViewModel.P.size() > hotseatViewModel.L()) {
            PreferenceDataSource preferenceDataSource = hotseatViewModel.f7012u;
            int iL = preferenceDataSource.getAppsButton().getValue().booleanValue() ? hotseatViewModel.L() - 1 : hotseatViewModel.L();
            boolean zBooleanValue = preferenceDataSource.getAppsButton().getValue().booleanValue();
            ArrayList arrayList = hotseatViewModel.P;
            int size = zBooleanValue ? arrayList.size() - 2 : arrayList.size() - 1;
            ArrayList arrayList2 = new ArrayList();
            if (iL <= size) {
                while (true) {
                    arrayList2.add(((fc.i) arrayList.remove(size)).b());
                    if (size == iL) {
                        break;
                    }
                    size--;
                }
            }
            LogTagBuildersKt.info(hotseatViewModel, "HomeUp addToHomeItems = " + arrayList2 + " ");
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(hotseatViewModel), null, null, new h0(hotseatViewModel, arrayList2, null), 3, null);
            HotseatViewModel.j0(this.f15290e, true, true, null, true, null, false, 52);
        }
        return mm.n.f17980a;
    }
}
