package sj;

import android.view.View;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.ImageView;
import androidx.recyclerview.widget.t2;
import com.samsung.app.honeyspace.edge.cocktailsettings.search.ContrastTextView;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends t2 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final View f22580e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ContrastTextView f22581h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ImageView f22582i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Button f22583j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final CheckBox f22584k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final View f22585l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final View f22586m;

    public i(View view) {
        super(view);
        this.f22580e = view.findViewById(R.id.edge_settings_layout);
        this.f22581h = (ContrastTextView) view.findViewById(R.id.panel_list_item_title);
        this.f22582i = (ImageView) view.findViewById(R.id.panel_list_item_img);
        this.f22584k = (CheckBox) view.findViewById(R.id.check);
        this.f22585l = view.findViewById(R.id.check_button);
        this.f22583j = (Button) view.findViewById(R.id.panel_edit);
        this.f22586m = view.findViewById(R.id.panel_preview);
    }
}
