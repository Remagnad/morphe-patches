package com.android.homescreen.easyWidget;

import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProvider;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.util.Log;
import com.honeyspace.sdk.source.EasyModeWidgetDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.samsung.android.sdk.cover.ScoverState;
import gi.k;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import mm.j;
import p4.m;

/* JADX INFO: loaded from: classes.dex */
public final class EasyModeWidgetProvider extends AppWidgetProvider {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Context f4737a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final j f4738b = k.G(new com.android.homescreen.easyWidget.a(this));

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public EasyModeWidgetDataSource f4739c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public m f4740d;

    public interface a {
    }

    /* JADX WARN: Code duplicated, block: B:67:0x0100  */
    @Override // android.appwidget.AppWidgetProvider, android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        String action;
        int length;
        boolean z2;
        super.onReceive(context, intent);
        if (context == null) {
            return;
        }
        this.f4737a = context;
        if (intent == null || (action = intent.getAction()) == null) {
            return;
        }
        int intExtra = intent.getIntExtra("appWidgetId", 0);
        this.f4739c = ((PreferenceDataSource) this.f4738b.getValue()).getEasyModeWidgetDataSource(intExtra);
        if (k.d("android.appwidget.action.APPWIDGET_DELETED", action)) {
            BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new p4.a(this, null), 3, null);
            return;
        }
        Context context2 = this.f4737a;
        if (context2 == null) {
            k.Z("context");
            throw null;
        }
        AppWidgetManager appWidgetManager = AppWidgetManager.getInstance(context2);
        k.l(appWidgetManager, "appWidgetManager");
        Context context3 = this.f4737a;
        if (context3 == null) {
            k.Z("context");
            throw null;
        }
        try {
            int[] appWidgetIds = appWidgetManager.getAppWidgetIds(new ComponentName(context3, (Class<?>) EasyModeWidgetProvider.class));
            length = appWidgetIds != null ? appWidgetIds.length : 0;
        } catch (IllegalStateException e3) {
            Log.e("EasyModeWidgetUtils", "getAppWidgetIds IllegalStateException e : " + e3);
        }
        if (length > 0) {
            if ("android.appwidget.action.APPWIDGET_UPDATE" == action || "android.appwidget.action.APPWIDGET_UPDATE_OPTIONS" == action || "com.sec.android.app.launcher.ACTION_EASY_MODE_WIDGET_SETTINGS_CHANGED" == action) {
                Context context4 = this.f4737a;
                if (context4 == null) {
                    k.Z("context");
                    throw null;
                }
                int[] appWidgetIds2 = intExtra != 0 ? new int[]{intExtra} : appWidgetManager.getAppWidgetIds(new ComponentName(context4, (Class<?>) EasyModeWidgetProvider.class));
                k.l(appWidgetIds2, "if (isValidWidgetId(appW…ntext))\n                }");
                for (int i6 : appWidgetIds2) {
                    m mVar = new m(context4, false);
                    this.f4740d = mVar;
                    EasyModeWidgetDataSource easyModeWidgetDataSource = this.f4739c;
                    if (easyModeWidgetDataSource == null) {
                        k.Z("dataSource");
                        throw null;
                    }
                    mVar.b(easyModeWidgetDataSource, i6);
                    m mVar2 = this.f4740d;
                    if (mVar2 == null) {
                        k.Z("widgetView");
                        throw null;
                    }
                    EasyModeWidgetDataSource easyModeWidgetDataSource2 = mVar2.f19690g;
                    if (easyModeWidgetDataSource2 == null) {
                        k.Z("dataSource");
                        throw null;
                    }
                    boolean zBooleanValue = easyModeWidgetDataSource2.getDarkModeMatch().getValue().booleanValue();
                    Context context5 = mVar2.f19684a;
                    if (zBooleanValue) {
                        k.m(context5, "context");
                        if ((context5.getResources().getConfiguration().uiMode & 48) == 32) {
                            z2 = false;
                        } else {
                            z2 = true;
                        }
                    } else {
                        z2 = true;
                    }
                    p4.k kVar = p4.k.f19680c;
                    if (z2) {
                        EasyModeWidgetDataSource easyModeWidgetDataSource3 = mVar2.f19690g;
                        if (easyModeWidgetDataSource3 == null) {
                            k.Z("dataSource");
                            throw null;
                        }
                        if (easyModeWidgetDataSource3.getTheme().getValue().intValue() == 0) {
                            kVar = p4.k.f19679b;
                        }
                        EasyModeWidgetDataSource easyModeWidgetDataSource4 = mVar2.f19690g;
                        if (easyModeWidgetDataSource4 == null) {
                            k.Z("dataSource");
                            throw null;
                        }
                        mVar2.a(kVar, easyModeWidgetDataSource4.getTransparency().getValue().intValue());
                    } else {
                        mVar2.a(kVar, ScoverState.TYPE_NFC_SMART_COVER);
                    }
                    EasyModeWidgetDataSource easyModeWidgetDataSource5 = mVar2.f19690g;
                    if (easyModeWidgetDataSource5 == null) {
                        k.Z("dataSource");
                        throw null;
                    }
                    mVar2.c(easyModeWidgetDataSource5.getWidgetType().getValue().intValue());
                    AppWidgetManager.getInstance(context5).updateAppWidget(mVar2.f19687d, mVar2.f19688e);
                }
            }
        }
    }
}
