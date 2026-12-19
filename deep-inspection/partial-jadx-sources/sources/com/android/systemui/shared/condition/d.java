package com.android.systemui.shared.condition;

import android.app.PendingIntent;
import android.app.RemoteAction;
import android.content.Intent;
import android.graphics.drawable.Icon;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityManager;
import android.widget.TextView;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LiveData;
import com.android.systemui.shared.launcher.AccessibilityManagerCompat;
import com.android.systemui.shared.rotation.RotationButtonController;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.performance.PerformancePolicy;
import com.honeyspace.gesture.extradisplaygesture.ExtraDisplayInputHandler;
import com.honeyspace.gesture.recentsanimation.LeashUpdater;
import com.honeyspace.gesture.recentsanimation.RecentsAnimationManager;
import com.honeyspace.gesture.utils.RoleComponentObserver;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.sec.android.app.launcher.R;
import com.sec.android.app.launcher.globalgesture.TouchInteractionService;
import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.apptray.ExpandableAppsGrid;
import gi.k;
import java.util.function.Consumer;
import javax.inject.Provider;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import p8.x;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class d implements Consumer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f4878a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f4879b;

    public /* synthetic */ d(int i6, Object obj) {
        this.f4878a = i6;
        this.f4879b = obj;
    }

    @Override // java.util.function.Consumer
    public final void accept(Object obj) {
        x xVar;
        LiveData liveData;
        int i6 = this.f4878a;
        Object obj2 = this.f4879b;
        switch (i6) {
            case 0:
                ((Monitor) obj2).lambda$updateConditionMetState$0((Monitor.Subscription.Token) obj);
                return;
            case 1:
                ((RotationButtonController) obj2).lambda$new$3((Boolean) obj);
                return;
            case 2:
                o8.b bVar = (o8.b) obj2;
                Boolean bool = (Boolean) obj;
                k.m(bVar, "this$0");
                LogTagBuildersKt.info(bVar, "Home Up pluginConnected=" + bVar.f18611i + " enable=" + bool);
                CoroutineScope coroutineScope = bVar.coroutineScope;
                if (coroutineScope != null) {
                    BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new o8.a(bVar, bool, null), 3, null);
                    return;
                } else {
                    k.Z("coroutineScope");
                    throw null;
                }
            case 3:
                p8.c cVar = (p8.c) obj2;
                Boolean bool2 = (Boolean) obj;
                k.m(cVar, "this$0");
                LogTagBuildersKt.info(cVar, "ExpandableAppsGrid  " + bool2);
                k.l(bool2, PerformancePolicy.ENABLED);
                if (!bool2.booleanValue() || (xVar = (x) cVar.f19902i.get(1)) == null) {
                    return;
                }
                Plugin plugin = xVar.f19899b;
                ExpandableAppsGrid expandableAppsGrid = plugin instanceof ExpandableAppsGrid ? (ExpandableAppsGrid) plugin : null;
                if (expandableAppsGrid != null) {
                    LogTagBuildersKt.info(cVar, "appsNumColumns=" + expandableAppsGrid.getAppsNumColumns() + " appsNumRows=" + expandableAppsGrid.getAppsNumRows());
                    PreferenceDataSource preferenceDataSourceC = cVar.c();
                    if (!xVar.f19898a || expandableAppsGrid.getAppsNumColumns() == 0 || expandableAppsGrid.getAppsNumRows() == 0) {
                        xVar.f19898a = true;
                        expandableAppsGrid.setCurrentAppsGrid(preferenceDataSourceC.getApplistCellX().getValue().intValue(), preferenceDataSourceC.getApplistCellY().getValue().intValue());
                        return;
                    } else {
                        if (preferenceDataSourceC.getApplistCellX().getValue().intValue() == expandableAppsGrid.getAppsNumColumns() && preferenceDataSourceC.getApplistCellY().getValue().intValue() == expandableAppsGrid.getAppsNumRows()) {
                            LogTagBuildersKt.info(cVar, "apps grid is same");
                            return;
                        }
                        CoroutineScope coroutineScope2 = cVar.f19901h;
                        if (coroutineScope2 != null) {
                            BuildersKt__Builders_commonKt.launch$default(coroutineScope2, null, null, new p8.a(preferenceDataSourceC, expandableAppsGrid, null), 3, null);
                            return;
                        }
                        return;
                    }
                }
                return;
            case 4:
                ExtraDisplayInputHandler.finish$lambda$0((ExtraDisplayInputHandler) obj2, (Boolean) obj);
                return;
            case 5:
                RecentsAnimationManager.setWindowBoundsInsets$lambda$0((RecentsAnimationManager) obj2, (LeashUpdater) obj);
                return;
            case 6:
                y1.a aVar = (y1.a) obj2;
                vh.c cVar2 = (vh.c) obj;
                aVar.getClass();
                if (cVar2 == null || (liveData = cVar2.f24563b) == null) {
                    return;
                }
                liveData.removeObservers((LifecycleOwner) aVar.f25912c);
                return;
            case 7:
                ((ViewGroup) obj2).addView(((wh.d) obj).f25053a);
                return;
            case 8:
                wh.d dVar = (wh.d) obj;
                boolean zEquals = ((String) obj2).equals(dVar.f25058f);
                TextView textView = dVar.f25055c;
                textView.setSelected(zEquals);
                textView.setTypeface(null, zEquals ? 1 : 0);
                dVar.f25054b.setChecked(zEquals);
                return;
            default:
                TouchInteractionService touchInteractionService = (TouchInteractionService) obj2;
                Boolean bool3 = (Boolean) obj;
                k.l(bool3, "isDefaultHome");
                boolean zBooleanValue = bool3.booleanValue();
                int i10 = TouchInteractionService.f8147q;
                Provider<RoleComponentObserver> provider = touchInteractionService.roleComponentObserverProvider;
                if (provider == null) {
                    k.Z("roleComponentObserverProvider");
                    throw null;
                }
                RoleComponentObserver roleComponentObserver = provider.get();
                Object systemService = touchInteractionService.getSystemService("accessibility");
                k.k(systemService, "null cannot be cast to non-null type android.view.accessibility.AccessibilityManager");
                AccessibilityManager accessibilityManager = (AccessibilityManager) systemService;
                Intent action = new Intent(roleComponentObserver.getHomeIntent()).setAction("android.intent.action.ALL_APPS");
                k.l(action, "Intent(observer.getHomeI…n(Intent.ACTION_ALL_APPS)");
                RemoteAction remoteAction = new RemoteAction(Icon.createWithResource(touchInteractionService.getApplicationContext(), R.drawable.ic_allapps), touchInteractionService.getString(R.string.all_apps), touchInteractionService.getString(R.string.all_apps), PendingIntent.getActivity(touchInteractionService.getApplicationContext(), 14, action, 201326592));
                if (zBooleanValue) {
                    new AccessibilityManagerCompat(accessibilityManager).registerSystemAction(remoteAction, 14);
                    return;
                } else {
                    new AccessibilityManagerCompat(accessibilityManager).unregisterSystemAction(14);
                    return;
                }
        }
    }
}
