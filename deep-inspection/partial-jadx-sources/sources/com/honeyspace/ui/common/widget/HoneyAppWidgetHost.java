package com.honeyspace.ui.common.widget;

import android.app.Activity;
import android.app.ActivityOptions;
import android.appwidget.AppWidgetHost;
import android.appwidget.AppWidgetHostView;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProviderInfo;
import android.content.Context;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.graphics.Point;
import android.os.Bundle;
import android.os.DeadObjectException;
import android.os.TransactionTooLargeException;
import android.view.View;
import android.widget.Toast;
import com.android.systemui.shared.launcher.AppWidgetHostCompat;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.qualifier.HomeAppContext;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.DeviceType;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.transition.WidgetInteraction;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.R;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import java.util.function.Function;
import kotlinx.coroutines.CoroutineScope;
import mm.h;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class HoneyAppWidgetHost extends AppWidgetHost implements LogTag {
    private final Context context;
    private final CoverSyncHelper coverSyncHelper;
    private final HoneySystemSource honeySystemSource;
    private final boolean isCacheWidgetEnabledOnBoot;
    private final boolean isFrontHost;
    private boolean listening;
    private final PreferenceDataSource preferenceDataSource;
    private boolean runWorkingThread;
    private final CoroutineScope scope;
    private List<HoneyAppWidgetHostView> tempMainThreadWidgets;
    private final WidgetInteraction widgetInteraction;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public HoneyAppWidgetHost(@HomeAppContext Context context, CoroutineScope coroutineScope, final WidgetInteraction widgetInteraction, PreferenceDataSource preferenceDataSource, int i6, CoverSyncHelper coverSyncHelper, HoneySystemSource honeySystemSource) {
        super(context, i6);
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        k.m(widgetInteraction, "widgetInteraction");
        k.m(preferenceDataSource, "preferenceDataSource");
        k.m(coverSyncHelper, "coverSyncHelper");
        k.m(honeySystemSource, "honeySystemSource");
        this.context = context;
        this.scope = coroutineScope;
        this.widgetInteraction = widgetInteraction;
        this.preferenceDataSource = preferenceDataSource;
        this.coverSyncHelper = coverSyncHelper;
        this.honeySystemSource = honeySystemSource;
        boolean z2 = false;
        z2 = false;
        final int i10 = 1;
        this.isFrontHost = i6 == 1025;
        AppWidgetHostCompat appWidgetHostCompat = new AppWidgetHostCompat();
        final int i11 = z2 ? 1 : 0;
        final int i12 = 2;
        appWidgetHostCompat.setInteractionHandler(this, new Function() { // from class: com.honeyspace.ui.common.widget.b
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                int i13 = i11;
                WidgetInteraction widgetInteraction2 = widgetInteraction;
                switch (i13) {
                    case 0:
                        return widgetInteraction2.getActivityLaunchOptions((AppWidgetHostView) obj);
                    case 1:
                        return widgetInteraction2.findHostViewAncestor((View) obj);
                    default:
                        return widgetInteraction2.getLaunchCookie((AppWidgetHostView) obj);
                }
            }
        }, new Function() { // from class: com.honeyspace.ui.common.widget.b
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                int i13 = i10;
                WidgetInteraction widgetInteraction2 = widgetInteraction;
                switch (i13) {
                    case 0:
                        return widgetInteraction2.getActivityLaunchOptions((AppWidgetHostView) obj);
                    case 1:
                        return widgetInteraction2.findHostViewAncestor((View) obj);
                    default:
                        return widgetInteraction2.getLaunchCookie((AppWidgetHostView) obj);
                }
            }
        }, new Function() { // from class: com.honeyspace.ui.common.widget.b
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                int i13 = i12;
                WidgetInteraction widgetInteraction2 = widgetInteraction;
                switch (i13) {
                    case 0:
                        return widgetInteraction2.getActivityLaunchOptions((AppWidgetHostView) obj);
                    case 1:
                        return widgetInteraction2.findHostViewAncestor((View) obj);
                    default:
                        return widgetInteraction2.getLaunchCookie((AppWidgetHostView) obj);
                }
            }
        });
        WidgetPreferenceHelper widgetPreferenceHelper = WidgetPreferenceHelper.INSTANCE;
        if (widgetPreferenceHelper.isNightModeSameAsBefore(context) && widgetPreferenceHelper.isOrientationSameAsBefore(context)) {
            z2 = true;
        }
        this.isCacheWidgetEnabledOnBoot = z2;
        this.runWorkingThread = true;
        this.tempMainThreadWidgets = new ArrayList();
    }

    private final String exceptionDetails(Exception exc) {
        return android.support.v4.media.e.r(" ,exception : ", exc instanceof DeadObjectException ? "DeadObjectException" : "TransactionTooLargeException", " ");
    }

    public static /* synthetic */ Bundle getConfigurationActivityOptions$default(HoneyAppWidgetHost honeyAppWidgetHost, int i6, String str, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            i6 = -1;
        }
        if ((i10 & 2) != 0) {
            str = "";
        }
        return honeyAppWidgetHost.getConfigurationActivityOptions(i6, str);
    }

    private final boolean isBinderSizeError(Exception exc) {
        return (exc instanceof TransactionTooLargeException) || (exc instanceof DeadObjectException);
    }

    private final boolean isConfigStartOptional(AppWidgetProviderInfo appWidgetProviderInfo) {
        int i6 = appWidgetProviderInfo.widgetFeatures;
        boolean z2 = (i6 & 1) > 0 && (i6 & 4) > 0;
        if (z2) {
            LogTagBuildersKt.info(this, "config optional flag is set thus skip config activity for : " + appWidgetProviderInfo.provider + " ");
        }
        return z2;
    }

    private final boolean isConfigurableWidget(Context context, int i6) {
        AppWidgetProviderInfo appWidgetInfo = AppWidgetManager.getInstance(context).getAppWidgetInfo(i6);
        return (appWidgetInfo.configure == null || isSamsungSkipCondition(context, appWidgetInfo) || isConfigStartOptional(appWidgetInfo)) ? false : true;
    }

    private final boolean isSamsungSkipCondition(Context context, AppWidgetProviderInfo appWidgetProviderInfo) {
        Object objN;
        try {
            ActivityInfo activityInfo = context.getPackageManager().getActivityInfo(appWidgetProviderInfo.configure, PackageManager.ComponentInfoFlags.of(640));
            Bundle bundle = activityInfo.metaData;
            if (bundle != null && activityInfo.packageName != null && bundle.getBoolean(WidgetManagerHelper.SKIP_WIDGET_CONFIGURE_METADATA_NAME)) {
                return true;
            }
            objN = n.f17980a;
        } catch (Throwable th2) {
            objN = uh.a.n(th2);
        }
        if (h.a(objN) == null) {
            return false;
        }
        LogTagBuildersKt.info(this, "Failed to get meta data");
        return false;
    }

    private final void printLogForWidgetError(Exception exc, Context context, String str, Integer num, AppWidgetProviderInfo appWidgetProviderInfo) {
        StringBuilder sbO = com.honeyspace.ui.common.parser.a.o(str);
        if (isBinderSizeError(exc)) {
            sbO.append(exceptionDetails(exc));
            sbO.append(widgetDetails(num, appWidgetProviderInfo));
            LogTagBuildersKt.infoToFile$default(this, context, this.scope, "Widget error occurred while " + ((Object) sbO), null, 8, null);
            return;
        }
        if (DeviceType.Companion.getIS_DEBUG_DEVICE()) {
            throw new RuntimeException(exc);
        }
        LogTagBuildersKt.errorInfo(this, ((Object) sbO) + " failed due to following cause : " + exc);
    }

    public static /* synthetic */ void printLogForWidgetError$default(HoneyAppWidgetHost honeyAppWidgetHost, Exception exc, Context context, String str, Integer num, AppWidgetProviderInfo appWidgetProviderInfo, int i6, Object obj) {
        honeyAppWidgetHost.printLogForWidgetError(exc, context, str, (i6 & 8) != 0 ? null : num, (i6 & 16) != 0 ? null : appWidgetProviderInfo);
    }

    private final boolean tryStartWidgetConfigureActivity(Context context, int i6, int i10) {
        try {
            k.k(context, "null cannot be cast to non-null type android.app.Activity");
            startAppWidgetConfigureActivityForResult((Activity) context, i6, 0, i10, getConfigurationActivityOptions$default(this, 0, null, 3, null));
            return true;
        } catch (Throwable th2) {
            if (h.a(uh.a.n(th2)) != null) {
                Toast.makeText(context, R.string.app_disabled, 0).show();
            }
            return false;
        }
    }

    private final String widgetDetails(Integer num, AppWidgetProviderInfo appWidgetProviderInfo) {
        if (num == null || appWidgetProviderInfo == null) {
            return "";
        }
        return ", widgetId: " + num + ", widgetProviderInfo: " + appWidgetProviderInfo;
    }

    public static /* synthetic */ String widgetDetails$default(HoneyAppWidgetHost honeyAppWidgetHost, Integer num, AppWidgetProviderInfo appWidgetProviderInfo, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            num = null;
        }
        if ((i6 & 2) != 0) {
            appWidgetProviderInfo = null;
        }
        return honeyAppWidgetHost.widgetDetails(num, appWidgetProviderInfo);
    }

    @Override // android.appwidget.AppWidgetHost
    public int allocateAppWidgetId() {
        return super.allocateAppWidgetId();
    }

    @Override // android.appwidget.AppWidgetHost
    public void clearViews() {
        super.clearViews();
    }

    public final HoneyAppWidgetHostView createDummyWidget(Context context) {
        k.m(context, "context");
        HoneyAppWidgetHostView honeyAppWidgetHostView = new HoneyAppWidgetHostView(context, true);
        honeyAppWidgetHostView.updateAppWidget(null);
        return honeyAppWidgetHostView;
    }

    public final AppWidgetHostView createWidgetView(Context context, int i6, AppWidgetProviderInfo appWidgetProviderInfo) {
        k.m(context, "context");
        try {
            AppWidgetHostView appWidgetHostViewCreateView = createView(context, i6, appWidgetProviderInfo);
            k.l(appWidgetHostViewCreateView, "{\n            super.crea… appWidgetInfo)\n        }");
            return appWidgetHostViewCreateView;
        } catch (Exception e3) {
            printLogForWidgetError(e3, context, "createView", Integer.valueOf(i6), appWidgetProviderInfo);
            HoneyAppWidgetHostView honeyAppWidgetHostViewOnCreateView = onCreateView(context, i6, appWidgetProviderInfo);
            if (isBinderSizeError(e3)) {
                honeyAppWidgetHostViewOnCreateView.showErrorView(i6, appWidgetProviderInfo);
            }
            return honeyAppWidgetHostViewOnCreateView;
        }
    }

    @Override // android.appwidget.AppWidgetHost
    public void deleteAppWidgetId(int i6) {
        super.deleteAppWidgetId(i6);
        LogTagBuildersKt.infoToFile$default(this, this.context, this.scope, android.support.v4.media.e.l("Widget ID deleted : ", i6), null, 8, null);
    }

    public final Bundle getConfigurationActivityOptions(int i6, String str) {
        k.m(str, "pkgName");
        ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
        activityOptionsMakeBasic.setPendingIntentBackgroundActivityStartMode(1);
        Bundle bundle = activityOptionsMakeBasic.toBundle();
        this.widgetInteraction.setWidgetViewIdForConfigActivity(i6, str);
        k.l(bundle, "makeBasic().apply {\n    …temId, pkgName)\n        }");
        return bundle;
    }

    public final boolean getRunWorkingThread() {
        return this.runWorkingThread;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return "HoneyAppWidgetHost";
    }

    public final boolean isFrontHost() {
        return this.isFrontHost;
    }

    @Override // android.appwidget.AppWidgetHost
    public void onAppWidgetRemoved(int i6) {
    }

    @Override // android.appwidget.AppWidgetHost
    public void onProviderChanged(int i6, AppWidgetProviderInfo appWidgetProviderInfo) {
        Object objN;
        LogTagBuildersKt.info(this, "onProviderChange " + (appWidgetProviderInfo != null ? appWidgetProviderInfo.provider : null));
        try {
            Point point = new Point(this.preferenceDataSource.getWorkspaceCellX().getValue().intValue(), this.preferenceDataSource.getWorkspaceCellY().getValue().intValue());
            HoneyAppWidgetProviderInfo.Companion companion = HoneyAppWidgetProviderInfo.Companion;
            Context context = this.context;
            if (appWidgetProviderInfo == null) {
                appWidgetProviderInfo = AppWidgetManager.getInstance(context).getAppWidgetInfo(i6);
            }
            k.l(appWidgetProviderInfo, "appWidgetInfo ?: AppWidg…ppWidgetInfo(appWidgetId)");
            HoneyAppWidgetProviderInfo honeyAppWidgetProviderInfoFromProviderInfo = companion.fromProviderInfo(context, appWidgetProviderInfo, point);
            super.onProviderChanged(i6, honeyAppWidgetProviderInfoFromProviderInfo);
            honeyAppWidgetProviderInfoFromProviderInfo.initSpans(this.context, point, true);
            objN = n.f17980a;
        } catch (Throwable th2) {
            objN = uh.a.n(th2);
        }
        if (h.a(objN) != null) {
            LogTagBuildersKt.info(this, "Error occurred while getting appwidget info");
        }
    }

    @Override // android.appwidget.AppWidgetHost
    public void onProvidersChanged() {
        LogTagBuildersKt.info(this, "onProvidersChanged");
        this.honeySystemSource.getPackageSource().updateWidgetMap();
    }

    public final void setRunWorkingThread(boolean z2) {
        this.runWorkingThread = z2;
        LogTagBuildersKt.info(this, "workingThread " + z2 + " " + this.tempMainThreadWidgets);
        if (this.runWorkingThread) {
            synchronized (this.tempMainThreadWidgets) {
                for (HoneyAppWidgetHostView honeyAppWidgetHostView : this.tempMainThreadWidgets) {
                    honeyAppWidgetHostView.setEnableExecutor(true);
                    honeyAppWidgetHostView.requestLayout();
                    honeyAppWidgetHostView.invalidate();
                }
                this.tempMainThreadWidgets.clear();
            }
        }
    }

    public final boolean startConfigActivityIfNeeded(Context context, int i6, int i10) {
        k.m(context, "context");
        if (isConfigurableWidget(context, i6)) {
            return tryStartWidgetConfigureActivity(context, i6, i10);
        }
        return false;
    }

    @Override // android.appwidget.AppWidgetHost
    public void startListening() {
        if (this.listening) {
            return;
        }
        this.listening = true;
        try {
            super.startListening();
        } catch (Exception e3) {
            printLogForWidgetError$default(this, e3, this.context, "startListening", null, null, 24, null);
        }
    }

    @Override // android.appwidget.AppWidgetHost
    public void stopListening() {
        if (this.listening) {
            this.listening = false;
            super.stopListening();
        }
    }

    @Override // android.appwidget.AppWidgetHost
    public HoneyAppWidgetHostView onCreateView(Context context, int i6, AppWidgetProviderInfo appWidgetProviderInfo) {
        k.m(context, "context");
        HoneyAppWidgetHostView honeyAppWidgetHostView = new HoneyAppWidgetHostView(context);
        honeyAppWidgetHostView.setEnableExecutor(this.runWorkingThread);
        if (!this.runWorkingThread) {
            synchronized (this.tempMainThreadWidgets) {
                this.tempMainThreadWidgets.add(honeyAppWidgetHostView);
            }
        }
        if (ModelFeature.Companion.isFoldModel() && this.coverSyncHelper.isCoverMainSyncEnabled() && ContextExtensionKt.isMainDisplay(context)) {
            honeyAppWidgetHostView.semForceOrientation(true, true);
        }
        if (Rune.Companion.getWIDGET_IMAGE_CACHE() && this.isCacheWidgetEnabledOnBoot) {
            honeyAppWidgetHostView.updateCachedWidget(i6);
        }
        return honeyAppWidgetHostView;
    }

    public final void deleteAppWidgetId(int i6, String str) {
        k.m(str, "reason");
        super.deleteAppWidgetId(i6);
        LogTagBuildersKt.infoToFile$default(this, this.context, this.scope, "Widget ID deleted : " + i6 + "  reason : " + str, null, 8, null);
    }
}
