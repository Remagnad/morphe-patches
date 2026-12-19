package s9;

import android.app.ActivityOptions;
import android.app.AlertDialog;
import android.content.Context;
import android.content.Intent;
import android.content.res.Resources;
import android.hardware.display.DisplayManager;
import android.view.Display;
import android.view.View;
import android.widget.Toast;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.search.ui.honeypot.presentation.DexSearchTipCardDialogLaunchActivity;
import com.honeyspace.ui.common.ModelFeature;
import f9.i2;
import f9.k2;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: loaded from: classes.dex */
public final class y extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22339e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i0 f22340h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ y(i0 i0Var, int i6) {
        super(1);
        this.f22339e = i6;
        this.f22340h = i0Var;
    }

    public final void invoke(View view) {
        int i6 = this.f22339e;
        i0 i0Var = this.f22340h;
        switch (i6) {
            case 0:
                gi.k.m(view, "it");
                i9.c.f14208e.d(SALogging.Constants.Screen.APPS_SELECTED);
                e eVar = i0Var.f22182i;
                f9.y yVar = eVar.f22132e.f18703h;
                yVar.getClass();
                BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new f9.w(yVar, null), 3, null);
                eVar.b();
                break;
            case 1:
                gi.k.m(view, "it");
                k2 k2Var = i0Var.f22182i.f22140o;
                k2Var.getClass();
                BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new i2(k2Var, null), 3, null);
                i9.c.f14208e.c(0, "514");
                break;
            case 2:
                gi.k.m(view, "it");
                k2 k2Var2 = i0Var.f22182i.f22140o;
                k2Var2.getClass();
                BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new i2(k2Var2, null), 3, null);
                Context context = view.getContext();
                gi.k.l(context, "it.context");
                e eVar2 = i0Var.f22182i;
                eVar2.getClass();
                try {
                    Intent intent = new Intent();
                    intent.setClassName(context, "com.honeyspace.search.ui.setting.SearchLocationSettingActivity");
                    ModelFeature.Companion companion = ModelFeature.Companion;
                    if (!(companion.isTabletModel() || companion.isFoldModel())) {
                        intent.addFlags(268435456);
                    }
                    Resources resources = context.getResources();
                    gi.k.l(resources, "context.resources");
                    context.startActivity(intent, eVar2.e(resources).toBundle());
                } catch (Exception unused) {
                    Toast.makeText(context, "TODO: fail to startTargetSetting", 0).show();
                }
                i9.c.f14208e.c(1, "514");
                break;
            case 3:
                gi.k.m(view, "it");
                i0Var.f22182i.f22140o.c();
                i9.c.f14208e.c(0, "515");
                break;
            case 4:
                gi.k.m(view, "it");
                i0Var.f22182i.f22140o.c();
                i9.c.f14208e.c(1, SALogging.Constants.Screen.HOME_SELECT_MODE);
                break;
            default:
                gi.k.m(view, "v");
                if (i0Var.f22182i.d()) {
                    Context context2 = i0Var.f22180e;
                    Intent intent2 = new Intent(context2, (Class<?>) DexSearchTipCardDialogLaunchActivity.class);
                    intent2.addFlags(335544320);
                    ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
                    if (i0Var.f22182i.c(context2)) {
                        Object systemService = context2.getSystemService("display");
                        gi.k.k(systemService, "null cannot be cast to non-null type android.hardware.display.DisplayManager");
                        Display[] displays = ((DisplayManager) systemService).getDisplays("com.samsung.android.hardware.display.category.DESKTOP");
                        gi.k.l(displays, "displays");
                        activityOptionsMakeBasic.setLaunchDisplayId((displays.length == 0) ^ true ? displays[0].getDisplayId() : 0);
                    }
                    context2.startActivity(intent2, activityOptionsMakeBasic.toBundle());
                } else {
                    Context context3 = view.getContext();
                    gi.k.l(context3, "v.context");
                    AlertDialog alertDialogQ = k9.c.q(context3, new y(i0Var, 5), new l(i0Var, 2));
                    if (alertDialogQ != null) {
                        alertDialogQ.show();
                    }
                }
                i9.c cVar = i9.c.f14208e;
                cVar.i(SALogging.Constants.Event.NAVIGATE_PAGE, "TNC_AGREE");
                cVar.d(SALogging.Constants.Screen.HOME_DOCKING_MODE);
                break;
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f22339e) {
            case 0:
                invoke((View) obj);
                break;
            case 1:
                invoke((View) obj);
                break;
            case 2:
                invoke((View) obj);
                break;
            case 3:
                invoke((View) obj);
                break;
            case 4:
                invoke((View) obj);
                break;
            case 5:
                this.f22340h.f22182i.f22140o.b(((Boolean) obj).booleanValue());
                break;
            default:
                invoke((View) obj);
                break;
        }
        return nVar;
    }
}
