package p4;

import android.content.Context;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.RemoteViews;
import com.android.homescreen.easyWidget.EasyModeWidgetSettingsView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class i implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ z f19670e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ EasyModeWidgetSettingsView f19671h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ k f19672i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f19673j;

    public i(z zVar, EasyModeWidgetSettingsView easyModeWidgetSettingsView, k kVar, int i6) {
        this.f19670e = zVar;
        this.f19671h = easyModeWidgetSettingsView;
        this.f19672i = kVar;
        this.f19673j = i6;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0044  */
    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        k kVar;
        boolean zBooleanValue = ((Boolean) obj).booleanValue();
        z zVar = this.f19670e;
        if (!gi.k.d(zVar.f16619e, Boxing.boxBoolean(zBooleanValue))) {
            zVar.f16619e = Boxing.boxBoolean(zBooleanValue);
            EasyModeWidgetSettingsView easyModeWidgetSettingsView = this.f19671h;
            m mVar = easyModeWidgetSettingsView.f4746e;
            if (mVar == null) {
                gi.k.Z("widgetPreview");
                throw null;
            }
            if (zBooleanValue) {
                Context context = easyModeWidgetSettingsView.getContext();
                gi.k.l(context, "context");
                if ((context.getResources().getConfiguration().uiMode & 48) == 32) {
                    kVar = k.f19680c;
                } else {
                    kVar = this.f19672i;
                }
            } else {
                kVar = this.f19672i;
            }
            gi.k.m(kVar, "theme");
            mVar.a(kVar, this.f19673j);
            RemoteViews remoteViews = mVar.f19688e;
            Context context2 = easyModeWidgetSettingsView.getContext();
            FrameLayout frameLayout = easyModeWidgetSettingsView.f4750k;
            if (frameLayout == null) {
                gi.k.Z("previewContainer");
                throw null;
            }
            View viewApply = remoteViews.apply(context2, frameLayout);
            FrameLayout frameLayout2 = easyModeWidgetSettingsView.f4750k;
            if (frameLayout2 == null) {
                gi.k.Z("previewContainer");
                throw null;
            }
            frameLayout2.removeAllViewsInLayout();
            FrameLayout frameLayout3 = easyModeWidgetSettingsView.f4750k;
            if (frameLayout3 == null) {
                gi.k.Z("previewContainer");
                throw null;
            }
            frameLayout3.addView(viewApply);
        }
        return n.f17980a;
    }
}
