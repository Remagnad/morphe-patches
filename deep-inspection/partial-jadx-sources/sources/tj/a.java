package tj;

import android.content.Context;
import android.graphics.Bitmap;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.CheckBox;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.t2;
import com.samsung.app.honeyspace.edge.cocktailsettings.view.widget.MaskingPreview;
import com.sec.android.app.launcher.R;
import hk.j;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.Objects;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends k1 {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Context f23229h;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f23231j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public View.OnClickListener f23232k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public View.OnKeyListener f23233l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public View.OnLongClickListener f23234m;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f23228e = new ArrayList();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final r6.c f23230i = new r6.c(9);

    public a(Context context) {
        this.f23229h = context;
    }

    public final int a() {
        Iterator it = this.f23228e.iterator();
        int i6 = 0;
        while (it.hasNext()) {
            if (((yj.b) it.next()).f26159q) {
                i6++;
            }
        }
        return i6;
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemCount() {
        return this.f23228e.size();
    }

    @Override // androidx.recyclerview.widget.k1
    public final long getItemId(int i6) {
        return Objects.hashCode(this.f23228e.get(i6));
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onBindViewHolder(t2 t2Var, int i6) {
        b bVar = (b) t2Var;
        ArrayList arrayList = this.f23228e;
        yj.b bVar2 = (yj.b) arrayList.get(i6);
        String str = bVar2.f26156n;
        if (str == null) {
            bVar.f23238j.setText(R.string.settings_no_panel_name);
        } else {
            bVar.f23238j.setText(str);
        }
        String str2 = ((yj.b) arrayList.get(i6)).f26156n;
        r6.c cVar = this.f23230i;
        Bitmap bitmapI = cVar.i(str2);
        Context context = this.f23229h;
        if (bitmapI == null) {
            bitmapI = hi.a.w(context, bVar2.f26150h, bVar2.f26153k, bVar2.f26154l, bVar2.f26152j);
            cVar.j(bitmapI, str2);
        }
        MaskingPreview maskingPreview = bVar.f23236h;
        maskingPreview.setImageBitmap(bitmapI);
        maskingPreview.clearColorFilter();
        Integer numValueOf = Integer.valueOf(i6);
        View view = bVar.f23237i;
        view.setTag(numValueOf);
        bVar.itemView.setPadding(context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_start_margin), 0, context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_end_margin), 0);
        if (i6 == 0) {
            bVar.itemView.setPaddingRelative(context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_list_start_margin), 0, context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_end_margin), 0);
        } else if (i6 == getItemCount() - 1) {
            bVar.itemView.setPaddingRelative(context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_start_margin), 0, context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_list_end_margin), 0);
        } else {
            bVar.itemView.setPadding(context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_start_margin), 0, context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_end_margin), 0);
        }
        boolean z2 = bVar2.f26159q;
        StringBuilder sb2 = new StringBuilder();
        if (z2) {
            sb2.append(context.getString(R.string.checked_tts));
        } else {
            sb2.append(context.getString(R.string.not_checked_tts));
        }
        sb2.append(", ");
        sb2.append(bVar2.f26156n);
        sb2.append(", ");
        sb2.append(context.getString(R.string.check_box));
        View view2 = bVar.f23235e;
        view2.setContentDescription(sb2);
        view2.setTag(Integer.valueOf(i6));
        boolean z3 = bVar2.f26159q;
        CheckBox checkBox = bVar.f23240l;
        checkBox.setChecked(z3);
        Integer numValueOf2 = Integer.valueOf(i6);
        View view3 = bVar.f23241m;
        view3.setTag(numValueOf2);
        int iA = a();
        Button button = bVar.f23239k;
        View view4 = bVar.f23242n;
        if (iA <= 1 && bVar2.f26159q) {
            if (this.f23231j) {
                button.setOnClickListener(this.f23232k);
            } else {
                button.setOnClickListener(null);
            }
            checkBox.setVisibility(0);
            view4.setVisibility(8);
            checkBox.setEnabled(false);
            checkBox.setOnKeyListener(null);
            view3.setOnClickListener(null);
            view2.setOnClickListener(null);
            view.setOnClickListener(null);
            view.setOnLongClickListener(null);
            bVar.itemView.setEnabled(true);
        } else if (this.f23231j) {
            if (bVar2.f26159q) {
                button.setOnClickListener(this.f23232k);
                view.setOnLongClickListener(this.f23234m);
            } else {
                button.setOnClickListener(null);
                view.setOnLongClickListener(null);
            }
            checkBox.setVisibility(0);
            view4.setVisibility(8);
            checkBox.setEnabled(true);
            checkBox.setOnKeyListener(this.f23233l);
            view3.setOnClickListener(this.f23232k);
            view2.setOnClickListener(this.f23232k);
            view.setOnClickListener(this.f23232k);
            bVar.itemView.setEnabled(true);
        } else {
            checkBox.setVisibility(0);
            view4.setVisibility(8);
            checkBox.setEnabled(false);
            checkBox.setOnKeyListener(null);
            view3.setOnClickListener(null);
            view2.setOnClickListener(null);
            view.setOnClickListener(null);
            button.setOnClickListener(null);
            view.setOnLongClickListener(null);
            view2.setClickable(false);
            view2.setEnabled(false);
            bVar.itemView.setEnabled(false);
        }
        button.setTag(Integer.valueOf(i6));
        button.setContentDescription(bVar2.e() + " " + context.getResources().getString(R.string.settings_edit));
        button.semSetHoverPopupType(0);
        button.semSetButtonShapeEnabled(true);
        if (bVar2.d() == null) {
            button.setVisibility(4);
            return;
        }
        if (this.f23231j && bVar2.h() && j.i(context, bVar2)) {
            button.setVisibility(0);
            button.setEnabled(true);
            button.setTextColor(context.getResources().getColor(R.color.settings_edit_btn_color, null));
        } else {
            if (!bVar2.h() || !j.i(context, bVar2)) {
                button.setVisibility(4);
                return;
            }
            button.setVisibility(0);
            button.setEnabled(false);
            button.setTextColor(context.getResources().getColor(R.color.settings_edit_btn_color_deactivated, null));
        }
    }

    @Override // androidx.recyclerview.widget.k1
    public final t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        return new b(LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.settings_panel_item, viewGroup, false));
    }
}
