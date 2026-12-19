package j8;

import android.appwidget.AppWidgetHost;
import android.appwidget.AppWidgetManager;
import android.content.ComponentName;
import android.content.Context;
import android.os.Bundle;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostHolderKt;

/* JADX INFO: loaded from: classes.dex */
public final class g1 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f14969e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final DisplayType f14970h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f14971i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final AppWidgetHost f14972j;

    public g1(Context context, DisplayType displayType) {
        gi.k.m(context, "context");
        gi.k.m(displayType, "displayType");
        this.f14969e = context;
        this.f14970h = displayType;
        this.f14971i = "WidgetRestoreHelper";
        this.f14972j = new AppWidgetHost(context, displayType == DisplayType.MAIN ? 1024 : HoneyAppWidgetHostHolderKt.COVER_HOST_ID);
    }

    public final boolean a(int i6, int i10, ComponentName componentName) {
        AppWidgetManager appWidgetManager = AppWidgetManager.getInstance(this.f14969e);
        Bundle bundle = new Bundle();
        bundle.putString("appWidgetIdForceAllocMode", "ifEmpty");
        bundle.putInt("appWidgetIdForceAllocHostId", this.f14970h == DisplayType.MAIN ? 1024 : HoneyAppWidgetHostHolderKt.COVER_HOST_ID);
        bundle.putInt("Old_WidgetId", i6);
        bundle.putInt("New_WidgetId", i10);
        if (appWidgetManager.bindAppWidgetIdIfAllowed(i10, componentName, bundle)) {
            return true;
        }
        this.f14972j.deleteAppWidgetId(i10);
        LogTagBuildersKt.warn(this, "Fail to restore appWidget - " + componentName);
        return false;
    }

    public final int b(int i6) {
        return AppWidgetManager.getInstance(this.f14969e).getAppWidgetInfo(i6) != null ? this.f14972j.allocateAppWidgetId() : i6;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f14971i;
    }
}
