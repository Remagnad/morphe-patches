package p4;

import android.widget.SeekBar;
import android.widget.TextView;
import com.android.homescreen.easyWidget.EasyModeWidgetSettingsView;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.source.EasyModeWidgetDataSource;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final class h implements SeekBar.OnSeekBarChangeListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ EasyModeWidgetSettingsView f19669a;

    public h(EasyModeWidgetSettingsView easyModeWidgetSettingsView) {
        this.f19669a = easyModeWidgetSettingsView;
    }

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public final void onProgressChanged(SeekBar seekBar, int i6, boolean z2) {
        gi.k.m(seekBar, "seekBar");
        EasyModeWidgetSettingsView easyModeWidgetSettingsView = this.f19669a;
        TextView textView = easyModeWidgetSettingsView.f4748i;
        if (textView == null) {
            gi.k.Z("currentTransparencyTextView");
            throw null;
        }
        textView.setText(easyModeWidgetSettingsView.a(i6));
        EasyModeWidgetDataSource easyModeWidgetDataSource = easyModeWidgetSettingsView.f4754o;
        if (easyModeWidgetDataSource != null) {
            easyModeWidgetSettingsView.e(easyModeWidgetDataSource.getTheme().getValue().intValue() == 0 ? k.f19679b : k.f19680c, i6);
        } else {
            gi.k.Z("dataSource");
            throw null;
        }
    }

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public final void onStartTrackingTouch(SeekBar seekBar) {
        gi.k.m(seekBar, "seekBar");
    }

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public final void onStopTrackingTouch(SeekBar seekBar) {
        gi.k.m(seekBar, "seekBar");
        EasyModeWidgetSettingsView easyModeWidgetSettingsView = this.f19669a;
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(easyModeWidgetSettingsView), null, null, new g(easyModeWidgetSettingsView, seekBar, null), 3, null);
        int i6 = EasyModeWidgetSettingsView.f4745p;
        easyModeWidgetSettingsView.c();
    }
}
