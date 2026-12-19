package la;

import android.content.ClipData;
import android.content.ClipDescription;
import android.content.Context;
import android.content.Intent;
import android.content.pm.LauncherApps;
import android.view.View;
import com.android.systemui.shared.launcher.ClipDescriptionCompat;
import com.android.systemui.shared.launcher.LauncherAppsCompat;
import com.honeyspace.common.utils.KeyguardManagerHelper;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class l implements b {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f16818e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ApplistViewModel f16819h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CoroutineScope f16820i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneySharedData f16821j;

    public l(Context context, ApplistViewModel applistViewModel, CoroutineScope coroutineScope, HoneySharedData honeySharedData) {
        gi.k.m(context, "context");
        gi.k.m(applistViewModel, "viewModel");
        gi.k.m(coroutineScope, "scope");
        gi.k.m(honeySharedData, "honeySharedData");
        this.f16818e = context;
        this.f16819h = applistViewModel;
        this.f16820i = coroutineScope;
        this.f16821j = honeySharedData;
    }

    @Override // la.b
    public final boolean a(View view, ha.e eVar) {
        ClipData clipData;
        gi.k.m(view, "view");
        if (eVar.isFolderItem()) {
            return true;
        }
        KeyguardManagerHelper keyguardManagerHelper = KeyguardManagerHelper.INSTANCE;
        Context context = this.f16818e;
        if (keyguardManagerHelper.isKeyguardState(context)) {
            OverlayAppsHelper.INSTANCE.showToastInKeyGuardState(context);
            return true;
        }
        k kVar = new k(view, this, 0);
        if (eVar instanceof ha.c) {
            AppItem appItem = ((ha.c) eVar).f12930e;
            ClipDescription clipDescription = new ClipDescription(appItem.getLabel().getValue(), new String[]{ClipDescriptionCompat.MIMETYPE_APPLICATION_ACTIVITY});
            Object systemService = context.getSystemService("launcherapps");
            gi.k.k(systemService, "null cannot be cast to non-null type android.content.pm.LauncherApps");
            Intent intent = new Intent();
            intent.putExtra(ClipDescriptionCompat.EXTRA_PENDING_INTENT, LauncherAppsCompat.getMainActivityLaunchIntent((LauncherApps) systemService, appItem.getComponent().getComponentName(), null, appItem.getComponent().getUser()));
            intent.putExtra("android.intent.extra.USER", appItem.getComponent().getUser());
            OverlayAppsHelper.INSTANCE.putExtraForDnDSaLogging(intent);
            clipData = new ClipData(clipDescription, new ClipData.Item(intent));
        } else {
            clipData = new ClipData("", new String[]{""}, new ClipData.Item(""));
        }
        if (view.startDragAndDrop(clipData, kVar, null, 768)) {
            OverlayAppsHelper.INSTANCE.notifyCloseOverlayApps(this.f16820i, this.f16821j);
            BuildersKt__Builders_commonKt.launch$default(this.f16820i, null, null, new j(eVar, null), 3, null);
        }
        return true;
    }
}
