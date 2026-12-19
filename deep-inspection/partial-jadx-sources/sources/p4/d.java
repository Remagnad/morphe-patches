package p4;

import android.widget.CompoundButton;
import com.android.homescreen.easyWidget.EasyModeWidgetSettingsView;
import com.google.android.material.chip.Chip;
import com.samsung.app.honeyspace.edge.routine.EdgePanelRoutineSetting;
import com.sec.android.app.launcher.R;
import f.u0;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class d implements CompoundButton.OnCheckedChangeListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19658e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f19659h;

    public /* synthetic */ d(int i6, Object obj) {
        this.f19658e = i6;
        this.f19659h = obj;
    }

    @Override // android.widget.CompoundButton.OnCheckedChangeListener
    public final void onCheckedChanged(CompoundButton compoundButton, boolean z2) {
        int i6 = this.f19658e;
        Object obj = this.f19659h;
        switch (i6) {
            case 0:
                EasyModeWidgetSettingsView easyModeWidgetSettingsView = (EasyModeWidgetSettingsView) obj;
                int i10 = EasyModeWidgetSettingsView.f4745p;
                gi.k.m(easyModeWidgetSettingsView, "this$0");
                easyModeWidgetSettingsView.b(z2);
                break;
            case 1:
                Chip chip = (Chip) obj;
                r6.h hVar = chip.f5087p;
                if (hVar != null) {
                    r6.a aVar = (r6.a) ((u0) hVar).f10108h;
                    if (!z2 ? aVar.e(chip, aVar.f21241e) : aVar.a(chip)) {
                        aVar.d();
                    }
                }
                CompoundButton.OnCheckedChangeListener onCheckedChangeListener = chip.f5086o;
                if (onCheckedChangeListener != null) {
                    onCheckedChangeListener.onCheckedChanged(compoundButton, z2);
                }
                break;
            case 2:
                ba.e eVar = (ba.e) obj;
                gi.k.m(eVar, "this$0");
                eVar.f3662i = z2;
                eVar.e();
                break;
            default:
                EdgePanelRoutineSetting edgePanelRoutineSetting = (EdgePanelRoutineSetting) obj;
                edgePanelRoutineSetting.f8052h.notifyDataSetChanged();
                edgePanelRoutineSetting.f8057m = z2;
                if (z2) {
                    edgePanelRoutineSetting.f8058n.setText(edgePanelRoutineSetting.getText(R.string.edge_settings_on));
                } else {
                    edgePanelRoutineSetting.f8058n.setText(edgePanelRoutineSetting.getText(R.string.settings_off));
                }
                edgePanelRoutineSetting.f8054j.setEnabled(edgePanelRoutineSetting.a());
                break;
        }
    }
}
