package ma;

import androidx.appcompat.widget.b3;
import androidx.databinding.ObservableArrayList;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.Outcome;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class r0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f17668e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17669h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ String f17670i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r0(ApplistViewModel applistViewModel, String str, Continuation continuation) {
        super(2, continuation);
        this.f17669h = applistViewModel;
        this.f17670i = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        r0 r0Var = new r0(this.f17669h, this.f17670i, continuation);
        r0Var.f17668e = obj;
        return r0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((r0) create((Outcome) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        boolean z2;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Outcome outcome = (Outcome) this.f17668e;
        boolean z3 = outcome instanceof Outcome.Start;
        mm.n nVar = mm.n.f17980a;
        ApplistViewModel applistViewModel = this.f17669h;
        if (z3) {
            applistViewModel.L = 0;
            applistViewModel.M = 0;
            applistViewModel.C.clear();
            LogTagBuildersKt.info(applistViewModel, "loadSearchResultItems, clear items");
        } else if (outcome instanceof Outcome.Success) {
            Object data = ((Outcome.Success) outcome).getData();
            gi.k.k(data, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.applist.domain.model.OverlayAppsSearchResult");
            ha.x xVar = (ha.x) data;
            List listW = xVar.f13016a;
            StringBuilder sbF = b3.f("loadSearchResultItems complete ", listW.size(), " ");
            boolean z9 = xVar.f13017b;
            sbF.append(z9);
            LogTagBuildersKt.info(applistViewModel, sbF.toString());
            int size = listW.size();
            if (size != 0 || applistViewModel.f6685r1) {
                if (size <= 0) {
                    applistViewModel.getClass();
                } else if (applistViewModel.f6685r1) {
                    applistViewModel.A0(false);
                }
                z2 = false;
            } else {
                applistViewModel.A0(true);
                z2 = true;
            }
            if (z2) {
                return nVar;
            }
            ObservableArrayList observableArrayList = applistViewModel.C;
            String str = this.f17670i;
            if (z9) {
                listW = ApplistViewModel.w(applistViewModel, listW, false, str, 1);
            } else {
                int i6 = applistViewModel.f6660j0 * applistViewModel.f6663k0;
                int i10 = 0;
                int i11 = 0;
                for (Object obj2 : listW) {
                    int i12 = i10 + 1;
                    if (i10 < 0) {
                        uh.a.k0();
                        throw null;
                    }
                    ha.e eVar = (ha.e) obj2;
                    eVar.c().getContrastWord().setValue(str);
                    eVar.g(i10 / i6);
                    eVar.h(i10 % i6);
                    if (eVar.d() != i11) {
                        i11++;
                    }
                    i10 = i12;
                }
            }
            observableArrayList.addAll(listW);
            applistViewModel.f6655h0.m(ApplistViewModel.L(applistViewModel.C));
            applistViewModel.f6655h0.e();
            applistViewModel.F.setValue(Boxing.boxBoolean(false));
        } else if (outcome instanceof Outcome.Failure) {
            applistViewModel.F.setValue(Boxing.boxBoolean(false));
            LogTagBuildersKt.errorInfo(applistViewModel, "load search items failed");
        }
        return nVar;
    }
}
