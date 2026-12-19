package wj;

import android.content.Context;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AbsListView;
import android.widget.BaseAdapter;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import androidx.recyclerview.widget.f3;
import com.samsung.app.honeyspace.edge.cocktailsettings.widget.ColorSelectorPreference;
import com.sec.android.app.launcher.R;
import hk.r;
import hk.s;
import hk.t;
import qj.e;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends BaseAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ColorSelectorPreference f25061e;

    public b(ColorSelectorPreference colorSelectorPreference) {
        this.f25061e = colorSelectorPreference;
    }

    @Override // android.widget.Adapter
    public final int getCount() {
        return 12;
    }

    @Override // android.widget.Adapter
    public final Object getItem(int i6) {
        return null;
    }

    @Override // android.widget.Adapter
    public final long getItemId(int i6) {
        return 0L;
    }

    @Override // android.widget.BaseAdapter, android.widget.Adapter
    public final int getItemViewType(int i6) {
        return 0;
    }

    @Override // android.widget.Adapter
    public final View getView(int i6, View view, ViewGroup viewGroup) {
        c cVar;
        int i10;
        ColorSelectorPreference colorSelectorPreference = this.f25061e;
        if (view == null) {
            view = LayoutInflater.from(colorSelectorPreference.f2972e).inflate(R.layout.edge_handler_color_item_holder, viewGroup, false);
            cVar = new c();
            cVar.f25063b = (RelativeLayout) view.findViewById(R.id.icon_container);
            cVar.f25064c = (Button) view.findViewById(R.id.color_icon);
            cVar.f25065d = (ImageView) view.findViewById(R.id.color_select_icon);
            view.setTag(cVar);
        } else {
            cVar = (c) view.getTag();
        }
        StringBuilder sb2 = new StringBuilder();
        r rVar = t.f13911a;
        int i11 = 0;
        while (true) {
            if (i11 >= rVar.size()) {
                i10 = 0;
                break;
            }
            if (((s) rVar.get(i11)).f13910c == i6) {
                i10 = i11 + 1;
                break;
            }
            i11++;
        }
        int i12 = colorSelectorPreference.f7979e0;
        Context context = colorSelectorPreference.f2972e;
        if (i12 == i10) {
            cVar.f25065d.setVisibility(0);
            cVar.f25065d.setColorFilter(context.getColor(((e) colorSelectorPreference.f7983j0).b(i10) == R.string.color_white ? R.color.edge_handler_color_item_selected_color_in_white : R.color.edge_handler_color_item_selected_color), PorterDuff.Mode.SRC_IN);
            sb2.append(context.getString(R.string.edge_lighting_color_selected_tts));
        } else {
            cVar.f25065d.setVisibility(4);
            sb2.append(context.getString(R.string.edge_lighting_color_not_selected_tts));
        }
        sb2.append(" ");
        if (i10 == 10) {
            cVar.f25064c.setBackgroundResource(R.drawable.edge_lighting_setting_color_select);
            sb2.append(context.getString(R.string.color_picker));
        } else {
            Drawable drawable = context.getDrawable(R.drawable.lighting_style_color_item_icon_bg);
            drawable.setColorFilter(((e) colorSelectorPreference.f7983j0).a(context, i10), PorterDuff.Mode.SRC_ATOP);
            cVar.f25064c.setBackground(drawable);
            sb2.append(context.getString(((e) colorSelectorPreference.f7983j0).b(i10)));
        }
        RelativeLayout relativeLayout = cVar.f25063b;
        AbsListView.LayoutParams layoutParams = (AbsListView.LayoutParams) relativeLayout.getLayoutParams();
        f3 f3Var = colorSelectorPreference.f7985l0;
        layoutParams.height = f3Var.f3223c;
        layoutParams.width = (f3Var.f3224d * 2) + f3Var.f3222b;
        relativeLayout.setLayoutParams(layoutParams);
        cVar.f25063b.setContentDescription(sb2);
        cVar.f25062a = i10;
        if (colorSelectorPreference.f7984k0) {
            cVar.f25063b.setEnabled(false);
            cVar.f25064c.setAlpha(0.4f);
        } else {
            cVar.f25063b.setEnabled(true);
            cVar.f25064c.setAlpha(1.0f);
        }
        return view;
    }

    @Override // android.widget.BaseAdapter, android.widget.Adapter
    public final int getViewTypeCount() {
        return 1;
    }

    @Override // android.widget.BaseAdapter
    public final void notifyDataSetChanged() {
        ColorSelectorPreference colorSelectorPreference = this.f25061e;
        colorSelectorPreference.Y(colorSelectorPreference.f0);
        super.notifyDataSetChanged();
    }
}
