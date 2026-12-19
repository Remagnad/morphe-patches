package tj;

import android.content.Context;
import android.graphics.Bitmap;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.picker.widget.x0;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.n0;
import androidx.recyclerview.widget.t2;
import com.samsung.app.honeyspace.edge.cocktailsettings.view.widget.MaskingPreview;
import com.sec.android.app.launcher.R;
import hk.y;
import java.util.ArrayList;
import qj.l;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends k1 {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Context f23244h;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final c f23246j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final n0 f23247k;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ArrayList f23243e = new ArrayList();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final r6.c f23245i = new r6.c(9);

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList f23248l = new ArrayList();

    public d(Context context, l lVar) {
        this.f23244h = context;
        this.f23246j = lVar;
        this.f23247k = new n0(new uj.a(context, this));
    }

    public final void a(int i6, int i10) {
        if (i6 != i10 && i10 >= 0 && i10 < this.f23243e.size() && i6 >= 0 && i6 < this.f23243e.size()) {
            yj.b bVar = (yj.b) this.f23243e.get(i6);
            this.f23243e.remove(i6);
            this.f23243e.add(i10, bVar);
        }
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemCount() {
        return this.f23243e.size();
    }

    @Override // androidx.recyclerview.widget.k1
    public final long getItemId(int i6) {
        return i6;
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onBindViewHolder(t2 t2Var, int i6) {
        e eVar = (e) t2Var;
        eVar.itemView.setTag(Integer.valueOf(i6));
        this.f23248l.add(eVar);
        yj.b bVar = (yj.b) this.f23243e.get(i6);
        boolean z2 = xj.a.f25724j;
        Context context = this.f23244h;
        if (z2) {
            eVar.itemView.setPadding(context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_reorder_start_margin), 0, context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_reorder_end_margin), 0);
        }
        String str = bVar.f26156n;
        TextView textView = eVar.f23250h;
        if (str == null) {
            textView.setText(R.string.settings_no_panel_name);
        } else {
            textView.setText(str);
        }
        String str2 = ((yj.b) this.f23243e.get(i6)).f26156n;
        r6.c cVar = this.f23245i;
        Bitmap bitmapI = cVar.i(str2);
        if (bitmapI == null) {
            bitmapI = hi.a.w(context, bVar.f26150h, bVar.f26153k, bVar.f26154l, bVar.f26152j);
            cVar.j(bitmapI, str2);
        }
        MaskingPreview maskingPreview = eVar.f23249e;
        maskingPreview.setImageBitmap(bitmapI);
        maskingPreview.setContentDescription(context.getString(R.string.settings_double_tap_and_hold_to_reorder_tts));
        boolean zL = y.l(context);
        View view = eVar.f23253k;
        if (zL) {
            view.setBackground(context.getDrawable(R.drawable.edge_reorder_edgepanels_preview_sh_dark_mtrl));
        } else {
            view.setBackground(context.getDrawable(R.drawable.edge_reorder_edgepanels_preview_sh_light_mtrl));
        }
        eVar.itemView.setAccessibilityDelegate(new x0(2, this));
        eVar.f23251i.setOnTouchListener(new androidx.picker.widget.f(4, this, eVar));
    }

    @Override // androidx.recyclerview.widget.k1
    public final t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        return new e(LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.settings_panel_reorder_item, viewGroup, false));
    }
}
