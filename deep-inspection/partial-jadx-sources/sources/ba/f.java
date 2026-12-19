package ba;

import android.content.ComponentName;
import android.os.UserHandle;
import com.honeyspace.search.ui.honeypot.presentation.privacy.SearchPrivacyPermissionActivity;
import com.honeyspace.search.ui.setting.SearchLocationSettingActivity;
import com.honeyspace.search.ui.setting.SearchMainSettingActivity;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class f implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f3665e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f3666h;

    public /* synthetic */ f(int i6, Object obj) {
        this.f3665e = i6;
        this.f3666h = obj;
    }

    public final Object a(Integer num) {
        n nVar = n.f17980a;
        int i6 = this.f3665e;
        Object obj = this.f3666h;
        switch (i6) {
            case 0:
                SearchPrivacyPermissionActivity searchPrivacyPermissionActivity = (SearchPrivacyPermissionActivity) obj;
                searchPrivacyPermissionActivity.setRequestedOrientation((num == null || num.intValue() != 1 || searchPrivacyPermissionActivity.getResources().getConfiguration().semIsPopOver()) ? -1 : 5);
                break;
            case 1:
                SearchLocationSettingActivity searchLocationSettingActivity = (SearchLocationSettingActivity) obj;
                searchLocationSettingActivity.setRequestedOrientation((num == null || num.intValue() != 1 || searchLocationSettingActivity.getResources().getConfiguration().semIsPopOver()) ? -1 : 5);
                break;
            default:
                SearchMainSettingActivity searchMainSettingActivity = (SearchMainSettingActivity) obj;
                searchMainSettingActivity.setRequestedOrientation((num == null || num.intValue() != 1 || searchMainSettingActivity.getResources().getConfiguration().semIsPopOver()) ? -1 : 5);
                break;
        }
        return nVar;
    }

    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        int i6 = this.f3665e;
        n nVar = n.f17980a;
        switch (i6) {
            case 0:
                a((Integer) obj);
                return nVar;
            case 1:
                a((Integer) obj);
                return nVar;
            case 2:
                a((Integer) obj);
                return nVar;
            default:
                yc.f fVar = (yc.f) obj;
                boolean z2 = fVar instanceof yc.a;
                Object obj2 = this.f3666h;
                if (!z2) {
                    if (!(fVar instanceof yc.e)) {
                        return nVar;
                    }
                    HotseatViewModel hotseatViewModel = (HotseatViewModel) obj2;
                    Iterator it = HotseatViewModel.f(hotseatViewModel, fVar.a().e()).iterator();
                    while (it.hasNext()) {
                        HotseatViewModel.o(fVar.a().e(), (fc.i) it.next(), hotseatViewModel);
                    }
                    return nVar;
                }
                HotseatViewModel hotseatViewModel2 = (HotseatViewModel) obj2;
                if (fVar.a().c() != hotseatViewModel2.f7019y.getPrimaryDisplayId()) {
                    return nVar;
                }
                int iE = fVar.a().e();
                ComponentName componentNameA = fVar.a().a();
                UserHandle userHandleSemOf = UserHandle.semOf(fVar.a().f());
                gi.k.l(userHandleSemOf, "semOf(event.item.userId)");
                Object objB = HotseatViewModel.b(hotseatViewModel2, iE, componentNameA, userHandleSemOf, continuation);
                return objB == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objB : nVar;
        }
    }
}
