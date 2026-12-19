package tj;

import android.content.Context;
import android.graphics.Bitmap;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import androidx.picker.widget.x0;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.t2;
import com.sec.android.app.launcher.R;
import hk.y;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends k1 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f23254e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ArrayList f23255h = new ArrayList();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final r6.c f23256i = new r6.c(9);

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public View.OnClickListener f23257j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f23258k;

    public f(Context context) {
        this.f23254e = context;
        this.f23258k = y.l(context);
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemCount() {
        return this.f23255h.size();
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onBindViewHolder(t2 t2Var, int i6) {
        g gVar = (g) t2Var;
        yj.b bVar = (yj.b) this.f23255h.get(i6);
        String str = bVar.f26156n;
        if (str == null) {
            gVar.f23262j.setText(R.string.settings_no_panel_name);
        } else {
            gVar.f23262j.setText(str);
        }
        String strA = bVar.a();
        r6.c cVar = this.f23256i;
        Bitmap bitmapI = cVar.i(strA);
        Context context = this.f23254e;
        if (bitmapI == null) {
            bitmapI = hi.a.w(context, bVar.f26150h, bVar.f26153k, bVar.f26154l, bVar.f26152j);
            cVar.j(bitmapI, strA);
        }
        gVar.f23260h.setImageBitmap(bitmapI);
        if (i6 == 0) {
            gVar.itemView.setPaddingRelative(context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_list_start_margin), 0, context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_end_margin), 0);
        } else if (i6 == getItemCount() - 1) {
            gVar.itemView.setPaddingRelative(context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_start_margin), 0, context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_list_end_margin), 0);
        } else {
            gVar.itemView.setPadding(context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_start_margin), 0, context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_end_margin), 0);
        }
        View view = gVar.f23259e;
        view.setContentDescription(bVar.f26156n);
        view.setTag(Integer.valueOf(i6));
        view.setOnClickListener(this.f23257j);
        view.setAccessibilityDelegate(new x0(3, this));
        Integer numValueOf = Integer.valueOf(i6);
        View view2 = gVar.f23261i;
        view2.setTag(numValueOf);
        view2.setOnClickListener(this.f23257j);
        view2.setContentDescription(context.getResources().getString(R.string.settings_uninstall));
        view2.semSetHoverPopupType(1);
    }

    @Override // androidx.recyclerview.widget.k1
    public final t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        View viewInflate = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.settings_panel_uninstall_item, viewGroup, false);
        ImageView imageView = (ImageView) viewInflate.findViewById(R.id.minus_button_img);
        boolean z2 = this.f23258k;
        Context context = this.f23254e;
        if (z2) {
            imageView.setImageDrawable(context.getResources().getDrawable(R.drawable.icon_minus_button_dark, null));
        } else {
            imageView.setImageDrawable(context.getResources().getDrawable(R.drawable.icon_minus_button, null));
        }
        return new g(viewInflate);
    }
}
