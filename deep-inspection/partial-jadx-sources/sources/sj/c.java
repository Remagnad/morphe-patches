package sj;

import android.view.View;
import android.widget.ImageView;
import android.widget.RatingBar;
import android.widget.TextView;
import androidx.recyclerview.widget.t2;
import com.samsung.app.honeyspace.edge.cocktailsettings.search.ContrastTextView;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends t2 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ContrastTextView f22570e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ImageView f22571h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final TextView f22572i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final TextView f22573j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final RatingBar f22574k;

    public c(View view) {
        super(view);
        this.f22570e = (ContrastTextView) view.findViewById(R.id.panel_list_item_title);
        this.f22571h = (ImageView) view.findViewById(R.id.panel_list_item_img);
        this.f22572i = (TextView) view.findViewById(R.id.panel_list_selling_price);
        this.f22573j = (TextView) view.findViewById(R.id.panel_list_original_price);
        this.f22574k = (RatingBar) view.findViewById(R.id.panel_list_item_ratingbar);
    }
}
