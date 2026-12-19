package jc;

import android.content.Intent;
import android.widget.Toast;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class m0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f15328e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15329h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m0(HotseatViewModel hotseatViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15329h = hotseatViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        m0 m0Var = new m0(this.f15329h, continuation);
        m0Var.f15328e = obj;
        return m0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((m0) create((Intent) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Intent intent = (Intent) this.f15328e;
        int intExtra = intent.getIntExtra(PairAppsItem.EXTRA_PAIRAPP_ADD_APP_PAIR_TO, -1);
        mm.n nVar = mm.n.f17980a;
        if (intExtra != 0) {
            return nVar;
        }
        HotseatViewModel hotseatViewModel = this.f15329h;
        if (hotseatViewModel.X && !hotseatViewModel.f7019y.isDockedTaskbar().getValue().booleanValue()) {
            LogTagBuildersKt.info(hotseatViewModel, "return. pair item add event is handling only in launcher hotseat");
            return nVar;
        }
        if (!hotseatViewModel.A()) {
            LogTagBuildersKt.info(hotseatViewModel, "return. exceed max item count");
            Toast.makeText(hotseatViewModel.f6983e, R.string.taskbar_maximum_toast, 0).show();
            return nVar;
        }
        PairAppsItem pairAppsItemCreateItem = PairAppsItem.Companion.createItem(intent, hotseatViewModel.f6994l.getNewHoneyId());
        if (pairAppsItemCreateItem != null) {
            boolean zBooleanValue = hotseatViewModel.f7012u.getAppsButton().getValue().booleanValue();
            ArrayList arrayList = hotseatViewModel.P;
            int size = zBooleanValue ? arrayList.size() - 1 : arrayList.size();
            fc.g gVar = new fc.g(pairAppsItemCreateItem, size);
            LogTagBuildersKt.info(hotseatViewModel, "Add PairApps to rank " + size + ", current size is " + arrayList.size());
            hotseatViewModel.t(size, gVar);
            HotseatViewModel.j0(hotseatViewModel, true, false, uh.a.Q(Boxing.boxInt(pairAppsItemCreateItem.getId())), true, null, false, 50);
        }
        return nVar;
    }
}
