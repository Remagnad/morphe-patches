package xk;

import android.content.Intent;
import android.view.View;
import com.samsung.app.honeyspace.edge.routine.EdgePanelRoutineSetting;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class a implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25741e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ EdgePanelRoutineSetting f25742h;

    public /* synthetic */ a(EdgePanelRoutineSetting edgePanelRoutineSetting, int i6) {
        this.f25741e = i6;
        this.f25742h = edgePanelRoutineSetting;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        String string;
        int i6 = this.f25741e;
        EdgePanelRoutineSetting edgePanelRoutineSetting = this.f25742h;
        switch (i6) {
            case 0:
                if (edgePanelRoutineSetting.f8057m) {
                    StringBuilder sb2 = new StringBuilder("1");
                    ArrayList arrayList = new ArrayList();
                    for (int i10 = 0; i10 < edgePanelRoutineSetting.f8051e.size(); i10++) {
                        b bVar = (b) edgePanelRoutineSetting.f8051e.get(i10);
                        if (bVar.f25746j) {
                            sb2.append(";");
                            sb2.append(bVar.f25743e);
                            arrayList.add(bVar.f25745i);
                        }
                    }
                    StringBuilder sb3 = new StringBuilder();
                    sb3.append((Object) edgePanelRoutineSetting.getText(R.string.edge_settings_on));
                    sb3.append(" : ");
                    if (arrayList.isEmpty()) {
                        string = edgePanelRoutineSetting.getString(R.string.not_assigned);
                    } else if (arrayList.size() == 1) {
                        string = (String) arrayList.get(0);
                    } else {
                        string = arrayList.size() == 2 ? edgePanelRoutineSetting.getString(R.string.launch_app_enabled_label_two_apps, arrayList.get(0), arrayList.get(1)) : edgePanelRoutineSetting.getResources().getQuantityString(R.plurals.plurals_routine_launch_panel_text, arrayList.size() - 2, arrayList.get(0), arrayList.get(1), Integer.valueOf(arrayList.size() - 2));
                    }
                    sb3.append(string);
                    String string2 = sb3.toString();
                    String string3 = sb2.toString();
                    Intent intent = new Intent();
                    intent.putExtra("label_params", string2);
                    intent.putExtra("intent_params", string3);
                    edgePanelRoutineSetting.setResult(-1, intent);
                } else {
                    String string4 = edgePanelRoutineSetting.getString(R.string.settings_off);
                    Intent intent2 = new Intent();
                    intent2.putExtra("label_params", string4);
                    intent2.putExtra("intent_params", "0");
                    edgePanelRoutineSetting.setResult(-1, intent2);
                }
                edgePanelRoutineSetting.finish();
                break;
            default:
                int i11 = EdgePanelRoutineSetting.f8050r;
                edgePanelRoutineSetting.finish();
                break;
        }
    }
}
