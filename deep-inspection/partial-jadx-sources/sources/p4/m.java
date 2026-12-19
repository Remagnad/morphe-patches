package p4;

import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.widget.RemoteViews;
import com.honeyspace.common.utils.whitebg.WhiteBgColorUpdater;
import com.honeyspace.sdk.source.EasyModeWidgetDataSource;
import com.sec.android.app.launcher.R;
import g1.y;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: loaded from: classes.dex */
public final class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f19684a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f19685b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f19687d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final RemoteViews f19688e;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public EasyModeWidgetDataSource f19690g;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final mm.j f19686c = gi.k.G(new y(8, this));

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final CoroutineScope f19689f = CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault());

    public m(Context context, boolean z2) {
        this.f19684a = context;
        this.f19685b = z2;
        this.f19688e = new RemoteViews(context.getPackageName(), R.layout.easy_mode_widget_view);
    }

    public final void a(k kVar, int i6) {
        k kVar2 = k.f19680c;
        int i10 = gi.k.d(kVar, kVar2) ? R.color.easy_mode_widget_bg_color_dark : R.color.easy_mode_widget_bg_color_light;
        Object obj = n0.g.f17990a;
        Context context = this.f19684a;
        int iA = o0.c.a(context, i10);
        RemoteViews remoteViews = this.f19688e;
        remoteViews.setInt(R.id.widget_background_image, "setColorFilter", iA);
        remoteViews.setInt(R.id.widget_background_image, "setImageAlpha", i6);
        WhiteBgColorUpdater whiteBgColorUpdater = (WhiteBgColorUpdater) this.f19686c.getValue();
        gi.k.m(whiteBgColorUpdater, "whiteBgColorUpdater");
        boolean zBooleanValue = whiteBgColorUpdater.getDarkFont().getValue().booleanValue();
        remoteViews.setTextColor(R.id.description, o0.c.a(context, !gi.k.d(kVar, k.f19679b) ? !gi.k.d(kVar, kVar2) || (zBooleanValue && i6 < 127) : zBooleanValue || i6 > 127 ? R.color.easy_mode_widget_text_color_light_theme : R.color.easy_mode_widget_text_color_dark_theme));
    }

    public final void b(EasyModeWidgetDataSource easyModeWidgetDataSource, int i6) {
        this.f19690g = easyModeWidgetDataSource;
        this.f19687d = i6;
        if (!this.f19685b) {
            Intent intent = new Intent();
            intent.setClassName("com.android.settings", "com.android.settings.Settings$EasyModeAppActivity");
            this.f19688e.setOnClickPendingIntent(R.id.widget_container, PendingIntent.getActivity(this.f19684a, 0, intent, 67108864));
        }
        EasyModeWidgetDataSource easyModeWidgetDataSource2 = this.f19690g;
        if (easyModeWidgetDataSource2 == null) {
            gi.k.Z("dataSource");
            throw null;
        }
        if (easyModeWidgetDataSource2.getWidgetType().getValue().intValue() == -1) {
            BuildersKt__Builders_commonKt.launch$default(this.f19689f, null, null, new l(this, null), 3, null);
            EasyModeWidgetDataSource easyModeWidgetDataSource3 = this.f19690g;
            if (easyModeWidgetDataSource3 != null) {
                c(easyModeWidgetDataSource3.getWidgetType().getValue().intValue());
            } else {
                gi.k.Z("dataSource");
                throw null;
            }
        }
    }

    public final void c(int i6) {
        if (i6 == 1) {
            this.f19688e.setTextViewText(R.id.description, this.f19684a.getText(R.string.easy_mode_widget_in_easy_text));
        }
    }
}
