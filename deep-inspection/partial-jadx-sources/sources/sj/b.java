package sj;

import android.content.Context;
import android.net.Uri;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.t2;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.StringTokenizer;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends k1 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f22565e;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ik.b f22567i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public String f22568j;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ArrayList f22566h = new ArrayList();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final a f22569k = new a(this);

    public b(Context context) {
        this.f22565e = context;
        ik.b bVar = new ik.b(context);
        this.f22567i = bVar;
        bVar.f14561f = context.getResources().getDimensionPixelSize(R.dimen.settings_search_result_image_height);
        bVar.f14560e = context.getResources().getDimensionPixelSize(R.dimen.settings_search_result_image_width);
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemCount() {
        return this.f22566h.size();
    }

    @Override // androidx.recyclerview.widget.k1
    public final long getItemId(int i6) {
        return i6;
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onBindViewHolder(t2 t2Var, int i6) {
        String strNextToken;
        c cVar = (c) t2Var;
        tk.d dVar = (tk.d) this.f22566h.get(i6);
        Context context = this.f22565e;
        if (i6 == 0) {
            cVar.itemView.setPaddingRelative(context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_list_start_margin), 0, context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_end_margin), 0);
        } else if (i6 == getItemCount() - 1) {
            cVar.itemView.setPaddingRelative(context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_start_margin), 0, context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_list_end_margin), 0);
        } else {
            cVar.itemView.setPadding(context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_start_margin), 0, context.getResources().getDimensionPixelOffset(R.dimen.settings_wide_panel_end_margin), 0);
        }
        cVar.f22570e.setText(dVar.f23275a);
        cVar.f22570e.setContrastWord(this.f22568j);
        ImageView imageView = cVar.f22571h;
        String str = null;
        imageView.setImageDrawable(null);
        this.f22567i.a(imageView, new ik.h(Uri.parse(dVar.f23276b)));
        if (TextUtils.isEmpty(dVar.f23279e)) {
            strNextToken = null;
        } else {
            StringTokenizer stringTokenizer = new StringTokenizer(dVar.f23279e, "|");
            String strNextToken2 = stringTokenizer.nextToken();
            strNextToken = stringTokenizer.hasMoreTokens() ? stringTokenizer.nextToken() : null;
            str = strNextToken2;
        }
        TextView textView = cVar.f22573j;
        if (textView != null) {
            textView.setVisibility(8);
        }
        boolean zIsEmpty = TextUtils.isEmpty(str);
        TextView textView2 = cVar.f22572i;
        if (zIsEmpty) {
            if (textView2 != null) {
                textView2.setVisibility(8);
            }
            if (textView != null) {
                textView.setVisibility(8);
            }
        } else if (!TextUtils.isEmpty(strNextToken)) {
            if (textView != null) {
                textView.setVisibility(0);
                textView.setText(str);
                textView.setPaintFlags(textView.getPaintFlags() | 16);
            }
            str = strNextToken;
        }
        if (textView2 != null) {
            textView2.setText(str);
        }
        float f10 = dVar.f23277c / 2.0f;
        cVar.f22574k.setRating(f10);
        cVar.itemView.findViewById(R.id.panel_list_item_ratingbar_container).setContentDescription(context.getResources().getString(R.string.rate_star, Float.toString(f10)));
        cVar.itemView.setTag(Integer.valueOf(i6));
        cVar.itemView.setOnClickListener(this.f22569k);
    }

    @Override // androidx.recyclerview.widget.k1
    public final t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        return new c(LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.galaxyapps_search_result_item, viewGroup, false));
    }
}
