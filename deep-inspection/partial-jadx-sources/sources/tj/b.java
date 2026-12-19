package tj;

import android.view.View;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.TextView;
import androidx.recyclerview.widget.t2;
import com.samsung.app.honeyspace.edge.cocktailsettings.view.widget.MaskingPreview;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends t2 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final View f23235e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final MaskingPreview f23236h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final View f23237i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final TextView f23238j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Button f23239k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final CheckBox f23240l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final View f23241m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final View f23242n;

    public b(View view) {
        super(view);
        this.f23235e = view.findViewById(R.id.edge_settings_layout);
        this.f23236h = (MaskingPreview) view.findViewById(R.id.panel_preview_image);
        this.f23237i = view.findViewById(R.id.panel_preview);
        this.f23239k = (Button) view.findViewById(R.id.panel_edit);
        this.f23238j = (TextView) view.findViewById(R.id.panel_label_text);
        this.f23240l = (CheckBox) view.findViewById(R.id.check);
        this.f23241m = view.findViewById(R.id.check_button);
        this.f23242n = view.findViewById(R.id.update);
    }
}
