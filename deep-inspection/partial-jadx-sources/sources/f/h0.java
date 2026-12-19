package f;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.UserHandle;
import androidx.lifecycle.ViewModelKt;
import com.android.systemui.shared.launcher.RemoteCallbackCompat;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.List;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final class h0 extends BroadcastReceiver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f9976a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f9977b;

    public /* synthetic */ h0(int i6, Object obj) {
        this.f9976a = i6;
        this.f9977b = obj;
    }

    @Override // android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        int i6 = this.f9976a;
        Object obj = this.f9977b;
        switch (i6) {
            case 0:
                ((i0) obj).i();
                return;
            case 1:
                x4.j jVar = (x4.j) obj;
                LogTagBuildersKt.info(jVar, "Receive broadcast intent: " + intent);
                if (context != null) {
                    jVar.a(context);
                    return;
                }
                return;
            case 2:
                intent.getData();
                c6.b bVar = (c6.b) obj;
                bVar.f4117l.a();
                bVar.f4118m.a();
                bVar.j(context);
                if ((bVar.f4121p & 2) != 0) {
                    bVar.g();
                    return;
                }
                return;
            case 3:
                i8.o oVar = (i8.o) obj;
                LogTagBuildersKt.info(oVar, "onReceive: WallpaperChanged");
                oVar.f14173u = true;
                oVar.f14176y = oVar.f() && !oVar.h();
                oVar.f14168p.clear();
                return;
            case 4:
                gi.k.m(context, "context");
                gi.k.m(intent, "intent");
                ((um.e) obj).invoke(context, intent);
                return;
            case 5:
                HotseatViewModel hotseatViewModel = (HotseatViewModel) obj;
                LogTagBuildersKt.info(hotseatViewModel, "onReceive: hotseat change to SM");
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(hotseatViewModel), null, null, new jc.k(hotseatViewModel, null), 3, null);
                return;
            case 6:
                if (intent != null) {
                    ((ue.i) obj).f23874o = intent.getIntExtra("android.intent.extra.user_handle", -1);
                }
                ue.i iVar = (ue.i) obj;
                LogTagBuildersKt.info(iVar, "onReceive: UserChanged, user:" + iVar.f23874o);
                List<UserHandle> userProfiles = iVar.f23873n.getUserProfiles();
                gi.k.l(userProfiles, "userManager.userProfiles");
                if (((Number) ue.i.i(iVar, userProfiles).get(0)).intValue() == iVar.f23874o) {
                    iVar.f23871l.registerDedicatedCallback(new RemoteCallbackCompat(new n0.f(9, iVar)), 1);
                    return;
                }
                return;
            default:
                um.a aVar = ((WorkspaceViewModel) obj).f7636z1;
                if (aVar != null) {
                    aVar.mo181invoke();
                    return;
                } else {
                    gi.k.Z("widgetShutdownTasksLambda");
                    throw null;
                }
        }
    }
}
