package sj;

import android.content.ComponentName;
import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.ImageView;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.t2;
import com.samsung.app.honeyspace.edge.cocktailsettings.search.ContrastTextView;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends k1 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f22590e;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ik.b f22593j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f22594k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public n0.f f22595l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public String f22596m;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ArrayList f22591h = new ArrayList();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public List f22592i = new ArrayList();

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final j f22597n = new j(this);

    public l(Context context) {
        this.f22590e = context;
        ik.b bVar = new ik.b(context);
        this.f22593j = bVar;
        bVar.f14561f = context.getResources().getDimensionPixelSize(R.dimen.settings_search_result_image_height);
        bVar.f14560e = context.getResources().getDimensionPixelSize(R.dimen.settings_search_result_image_width);
        this.f22594k = zn.a.I(context);
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemCount() {
        return this.f22591h.size();
    }

    @Override // androidx.recyclerview.widget.k1
    public final long getItemId(int i6) {
        return i6;
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onBindViewHolder(t2 t2Var, int i6) {
        i iVar = (i) t2Var;
        yj.b bVar = ((k) this.f22591h.get(i6)).f22588a;
        Context context = this.f22590e;
        if (i6 == 0) {
            iVar.itemView.setPaddingRelative(context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_list_start_margin), 0, context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_end_margin), 0);
        } else if (i6 == getItemCount() - 1) {
            iVar.itemView.setPaddingRelative(context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_start_margin), 0, context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_list_end_margin), 0);
        } else {
            iVar.itemView.setPadding(context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_start_margin), 0, context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_end_margin), 0);
        }
        iVar.f22583j.setTag(Integer.valueOf(i6));
        String str = bVar.e() + " " + context.getResources().getString(R.string.settings_edit);
        Button button = iVar.f22583j;
        button.setContentDescription(str);
        button.semSetHoverPopupType(0);
        button.semSetButtonShapeEnabled(true);
        ComponentName componentNameD = bVar.d();
        boolean z2 = this.f22594k;
        if (componentNameD == null) {
            button.setVisibility(4);
        } else if (z2 && bVar.h() && hk.j.i(context, bVar)) {
            button.setVisibility(0);
            button.setEnabled(true);
            button.setTextColor(context.getResources().getColor(R.color.settings_edit_btn_color, null));
        } else if (bVar.h() && hk.j.i(context, bVar)) {
            button.setVisibility(0);
            button.setEnabled(false);
            button.setTextColor(context.getResources().getColor(R.color.settings_edit_btn_color_deactivated, null));
        } else {
            button.setVisibility(4);
        }
        String strE = bVar.e();
        ContrastTextView contrastTextView = iVar.f22581h;
        if (strE == null) {
            contrastTextView.setText(R.string.settings_no_panel_name);
        } else {
            contrastTextView.setText(bVar.e());
            contrastTextView.setContrastWord(this.f22596m);
        }
        ImageView imageView = iVar.f22582i;
        imageView.setImageDrawable(null);
        ik.g gVar = ((k) this.f22591h.get(i6)).f22589b;
        if (gVar != null) {
            this.f22593j.a(imageView, gVar);
        }
        Integer numValueOf = Integer.valueOf(i6);
        View view = iVar.f22586m;
        view.setTag(numValueOf);
        iVar.itemView.setEnabled(true);
        Integer numValueOf2 = Integer.valueOf(i6);
        View view2 = iVar.f22580e;
        view2.setTag(numValueOf2);
        view2.setClickable(true);
        view2.setEnabled(true);
        boolean zH = bVar.h();
        CheckBox checkBox = iVar.f22584k;
        checkBox.setChecked(zH);
        Integer numValueOf3 = Integer.valueOf(i6);
        View view3 = iVar.f22585l;
        view3.setTag(numValueOf3);
        Iterator it = this.f22592i.iterator();
        int i10 = 0;
        while (it.hasNext()) {
            if (((yj.b) it.next()).f26159q) {
                i10++;
            }
        }
        j jVar = this.f22597n;
        if (i10 <= 1 && bVar.h()) {
            if (z2) {
                button.setOnClickListener(jVar);
            } else {
                button.setOnClickListener(null);
            }
            checkBox.setVisibility(0);
            checkBox.setEnabled(false);
            checkBox.setOnKeyListener(null);
            view3.setOnClickListener(null);
            iVar.itemView.setOnClickListener(null);
            view.setOnClickListener(null);
        } else if (z2) {
            if (bVar.h()) {
                button.setOnClickListener(jVar);
            } else {
                button.setOnClickListener(null);
            }
            checkBox.setVisibility(0);
            checkBox.setEnabled(true);
            view3.setOnClickListener(jVar);
            view.setOnClickListener(jVar);
        } else {
            checkBox.setVisibility(0);
            checkBox.setEnabled(false);
            checkBox.setOnKeyListener(null);
            view3.setOnClickListener(null);
            iVar.itemView.setOnClickListener(null);
            button.setOnClickListener(null);
            view.setOnClickListener(null);
            iVar.itemView.setClickable(false);
            iVar.itemView.setEnabled(false);
        }
        StringBuilder sb2 = new StringBuilder();
        if (bVar.h()) {
            sb2.append(context.getResources().getString(R.string.checked_tts));
            sb2.append(" ");
            sb2.append(bVar.e());
            sb2.append(" ");
        } else {
            sb2.append(context.getResources().getString(R.string.not_checked_tts));
            sb2.append(" ");
            sb2.append(bVar.e());
            sb2.append(" ");
        }
        sb2.append(context.getResources().getString(R.string.check_box));
        iVar.itemView.setContentDescription(sb2.toString());
    }

    @Override // androidx.recyclerview.widget.k1
    public final t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        return new i(LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.installed_search_result_item, viewGroup, false));
    }
}
