package androidx.appcompat.widget;

import android.util.Log;
import android.view.KeyEvent;
import android.view.View;
import android.widget.AdapterView;
import android.widget.CheckBox;
import android.widget.Toast;
import com.samsung.app.honeyspace.edge.routine.EdgePanelRoutineSetting;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class s2 implements AdapterView.OnItemClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f1284e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ KeyEvent.Callback f1285h;

    public /* synthetic */ s2(KeyEvent.Callback callback, int i6) {
        this.f1284e = i6;
        this.f1285h = callback;
    }

    @Override // android.widget.AdapterView.OnItemClickListener
    public final void onItemClick(AdapterView adapterView, View view, int i6, long j10) {
        Object item;
        int i10 = this.f1284e;
        KeyEvent.Callback callback = this.f1285h;
        switch (i10) {
            case 0:
                ((SearchView) callback).o(i6);
                break;
            case 1:
                a7.q qVar = (a7.q) callback;
                if (i6 < 0) {
                    y1 y1Var = qVar.f238j;
                    item = !y1Var.a() ? null : y1Var.f1363i.getSelectedItem();
                } else {
                    item = qVar.getAdapter().getItem(i6);
                }
                a7.q.a(qVar, item);
                AdapterView.OnItemClickListener onItemClickListener = qVar.getOnItemClickListener();
                y1 y1Var2 = qVar.f238j;
                if (onItemClickListener != null) {
                    if (view == null || i6 < 0) {
                        view = y1Var2.a() ? y1Var2.f1363i.getSelectedView() : null;
                        i6 = !y1Var2.a() ? -1 : y1Var2.f1363i.getSelectedItemPosition();
                        j10 = !y1Var2.a() ? Long.MIN_VALUE : y1Var2.f1363i.getSelectedItemId();
                    }
                    onItemClickListener.onItemClick(y1Var2.f1363i, view, i6, j10);
                }
                y1Var2.dismiss();
                break;
            default:
                EdgePanelRoutineSetting edgePanelRoutineSetting = (EdgePanelRoutineSetting) callback;
                if (edgePanelRoutineSetting.f8057m) {
                    CheckBox checkBox = (CheckBox) view.findViewById(R.id.iconview_checkbox);
                    xk.b bVar = ((xk.d) view.getTag()).f25752c;
                    if (edgePanelRoutineSetting.f8052h.a() <= 1 && bVar.f25746j) {
                        Log.i("Edge.EdgePanelRoutineSetting", "setEdgePanelChecked : checked count is 1 or less");
                    } else {
                        if (bVar.f25746j) {
                            checkBox.setChecked(false);
                            bVar.f25746j = false;
                        } else {
                            checkBox.setChecked(true);
                            bVar.f25746j = true;
                        }
                        if (bVar.f25746j && edgePanelRoutineSetting.f8052h.a() > 10) {
                            String quantityString = edgePanelRoutineSetting.getResources().getQuantityString(R.plurals.panel_count, 10, 10);
                            Toast toast = edgePanelRoutineSetting.f8055k;
                            if (toast != null) {
                                toast.cancel();
                            }
                            Toast toastMakeText = Toast.makeText(edgePanelRoutineSetting, quantityString, 0);
                            edgePanelRoutineSetting.f8055k = toastMakeText;
                            toastMakeText.show();
                            checkBox.setChecked(false);
                            bVar.f25746j = false;
                        }
                        edgePanelRoutineSetting.f8054j.setEnabled(edgePanelRoutineSetting.a());
                        edgePanelRoutineSetting.f8052h.notifyDataSetChanged();
                    }
                    break;
                }
                break;
        }
    }
}
