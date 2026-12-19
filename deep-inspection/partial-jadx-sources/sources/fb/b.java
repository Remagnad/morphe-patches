package fb;

import android.app.PendingIntent;
import android.content.ClipData;
import android.content.ClipDescription;
import android.content.Context;
import android.content.Intent;
import android.content.pm.LauncherApps;
import android.os.UserHandle;
import android.view.View;
import androidx.lifecycle.ViewModelKt;
import cb.j;
import cb.m;
import cb.n;
import com.android.systemui.shared.launcher.ClipDescriptionCompat;
import com.android.systemui.shared.launcher.LauncherAppsCompat;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.LoggingConstants;
import com.honeyspace.common.utils.IntentExtensionKt;
import com.honeyspace.common.utils.KeyguardManagerHelper;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import gi.k;
import hb.i0;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements g, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f10944e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final i0 f10945h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f10946i;

    public b(Context context, i0 i0Var) {
        k.m(context, "context");
        k.m(i0Var, "viewModel");
        this.f10944e = context;
        this.f10945h = i0Var;
        this.f10946i = "ExternalOpenFolderLongClickAction";
    }

    /* JADX WARN: Code duplicated, block: B:31:0x00fa  */
    /* JADX WARN: Code duplicated, block: B:33:0x00fe  */
    /* JADX WARN: Code duplicated, block: B:34:0x0101  */
    /* JADX WARN: Code duplicated, block: B:36:0x0123  */
    @Override // fb.g
    public final void a(View view, n nVar) {
        ClipData clipData;
        String str;
        k.m(view, "view");
        LogTagBuildersKt.info(this, "onLongClickOpenFolderItem: " + nVar);
        KeyguardManagerHelper keyguardManagerHelper = KeyguardManagerHelper.INSTANCE;
        Context context = this.f10944e;
        if (keyguardManagerHelper.isKeyguardState(context)) {
            OverlayAppsHelper.INSTANCE.showToastInKeyGuardState(context);
            return;
        }
        boolean z2 = nVar instanceof j;
        i0 i0Var = this.f10945h;
        if (z2 || (nVar instanceof m) || (nVar instanceof cb.k)) {
            Intent intent = new Intent();
            if (nVar instanceof cb.k) {
                cb.k kVar = (cb.k) nVar;
                Object systemService = context.getSystemService("launcherapps");
                k.k(systemService, "null cannot be cast to non-null type android.content.pm.LauncherApps");
                String packageName = kVar.c().getPackageName();
                ShortcutItem shortcutItem = kVar.f4433e;
                PendingIntent shortcutIntent = ((LauncherApps) systemService).getShortcutIntent(packageName, shortcutItem.getShortcutId(), null, shortcutItem.getUser());
                UserHandle user = shortcutItem.getUser();
                intent.putExtra(ClipDescriptionCompat.EXTRA_PENDING_INTENT, shortcutIntent);
                intent.putExtra("android.intent.extra.USER", user);
                intent.putExtra("android.intent.extra.PACKAGE_NAME", kVar.c().getPackageName());
                intent.putExtra("android.intent.extra.shortcut.ID", shortcutItem.getShortcutId());
            } else if (nVar instanceof m) {
                ShortcutItem shortcutItem2 = ((m) nVar).f4439e;
                PendingIntent activity = PendingIntent.getActivity(context, 0, shortcutItem2.getIntent(), 67108864);
                UserHandle user2 = shortcutItem2.getUser();
                intent.putExtra(ClipDescriptionCompat.EXTRA_PENDING_INTENT, activity);
                intent.putExtra("android.intent.extra.USER", user2);
            } else {
                if (z2) {
                    Object systemService2 = context.getSystemService("launcherapps");
                    k.k(systemService2, "null cannot be cast to non-null type android.content.pm.LauncherApps");
                    AppItem appItem = ((j) nVar).f4430e;
                    PendingIntent mainActivityLaunchIntent = LauncherAppsCompat.getMainActivityLaunchIntent((LauncherApps) systemService2, appItem.getComponent().getComponentName(), null, appItem.getComponent().getUser());
                    UserHandle user3 = appItem.getComponent().getUser();
                    intent.putExtra(ClipDescriptionCompat.EXTRA_PENDING_INTENT, mainActivityLaunchIntent);
                    intent.putExtra("android.intent.extra.USER", user3);
                } else {
                    intent = null;
                }
                if (intent != null) {
                    if (z2) {
                        str = ClipDescriptionCompat.MIMETYPE_APPLICATION_ACTIVITY;
                    } else {
                        str = ClipDescriptionCompat.MIMETYPE_APPLICATION_SHORTCUT;
                    }
                    clipData = new ClipData(new ClipDescription(nVar.d().getLabel().getValue(), new String[]{str}), new ClipData.Item(intent));
                } else {
                    clipData = new ClipData("", new String[]{""}, new ClipData.Item(""));
                }
            }
            int i6 = i0Var.P;
            if (i6 == 3 || i6 == 4) {
                OverlayAppsHelper.INSTANCE.putExtraForDnDSaLogging(intent);
            } else if (i6 == 5) {
                IntentExtensionKt.putExtraForDnDSaLogging(intent, LoggingConstants.DND_REQUEST_FROM_TASK_BAR);
            }
            if (intent != null) {
                if (z2) {
                    str = ClipDescriptionCompat.MIMETYPE_APPLICATION_ACTIVITY;
                } else {
                    str = ClipDescriptionCompat.MIMETYPE_APPLICATION_SHORTCUT;
                }
                clipData = new ClipData(new ClipDescription(nVar.d().getLabel().getValue(), new String[]{str}), new ClipData.Item(intent));
            } else {
                clipData = new ClipData("", new String[]{""}, new ClipData.Item(""));
            }
        } else {
            clipData = new ClipData("", new String[]{""}, new ClipData.Item(""));
        }
        if (view.startDragAndDrop(clipData, new la.k(view, this, 1), null, 768)) {
            OverlayAppsHelper.INSTANCE.notifyCloseOverlayApps(ViewModelKt.getViewModelScope(i0Var), i0Var.X());
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(i0Var), null, null, new a(nVar, null), 3, null);
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f10946i;
    }
}
