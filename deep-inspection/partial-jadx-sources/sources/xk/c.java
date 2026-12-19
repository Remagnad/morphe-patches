package xk;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.CheckBox;
import android.widget.TextView;
import com.samsung.app.honeyspace.edge.routine.EdgePanelRoutineSetting;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends ArrayAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f25747e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ArrayList f25748h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ EdgePanelRoutineSetting f25749i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(EdgePanelRoutineSetting edgePanelRoutineSetting, Context context, ArrayList arrayList) {
        super(context, R.layout.routine_panel_item, arrayList);
        this.f25749i = edgePanelRoutineSetting;
        this.f25747e = R.layout.routine_panel_item;
        this.f25748h = arrayList;
    }

    public final int a() {
        Iterator it = this.f25748h.iterator();
        int i6 = 0;
        while (it.hasNext()) {
            if (((b) it.next()).f25746j) {
                i6++;
            }
        }
        return i6;
    }

    @Override // android.widget.ArrayAdapter, android.widget.Adapter
    public final int getCount() {
        ArrayList arrayList = this.f25748h;
        if (arrayList != null) {
            return arrayList.size();
        }
        return 0;
    }

    @Override // android.widget.ArrayAdapter, android.widget.Adapter
    public final Object getItem(int i6) {
        return (b) this.f25748h.get(i6);
    }

    @Override // android.widget.ArrayAdapter, android.widget.Adapter
    public final View getView(int i6, View view, ViewGroup viewGroup) {
        d dVar;
        if (view == null) {
            view = LayoutInflater.from(getContext()).inflate(this.f25747e, viewGroup, false);
            dVar = new d();
            dVar.f25750a = (TextView) view.findViewById(R.id.label);
            dVar.f25751b = (CheckBox) view.findViewById(R.id.iconview_checkbox);
            tm.a.b0(dVar.f25750a);
            view.setTag(dVar);
        } else {
            dVar = (d) view.getTag();
        }
        b bVar = (b) this.f25748h.get(i6);
        dVar.f25752c = bVar;
        if (bVar != null) {
            TextView textView = dVar.f25750a;
            if (textView != null) {
                textView.setText(bVar.f25745i);
            }
            CheckBox checkBox = dVar.f25751b;
            if (checkBox != null) {
                checkBox.setChecked(dVar.f25752c.f25746j);
            }
            if (a() <= 1 && dVar.f25752c.f25746j) {
                CheckBox checkBox2 = dVar.f25751b;
                if (checkBox2 != null && dVar.f25750a != null) {
                    checkBox2.setEnabled(false);
                    dVar.f25751b.setAlpha(0.4f);
                    dVar.f25750a.setAlpha(0.4f);
                }
            } else if (this.f25749i.f8057m) {
                CheckBox checkBox3 = dVar.f25751b;
                if (checkBox3 != null && dVar.f25750a != null) {
                    checkBox3.setEnabled(true);
                    dVar.f25751b.setAlpha(1.0f);
                    dVar.f25750a.setAlpha(1.0f);
                }
            } else {
                CheckBox checkBox4 = dVar.f25751b;
                if (checkBox4 != null && dVar.f25750a != null) {
                    checkBox4.setEnabled(false);
                    dVar.f25751b.setAlpha(0.4f);
                    dVar.f25750a.setAlpha(0.4f);
                }
            }
        }
        return view;
    }
}
