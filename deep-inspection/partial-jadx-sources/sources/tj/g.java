package tj;

import android.view.View;
import android.widget.TextView;
import androidx.recyclerview.widget.t2;
import com.samsung.app.honeyspace.edge.cocktailsettings.view.widget.MaskingPreview;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends t2 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final View f23259e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final MaskingPreview f23260h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final View f23261i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final TextView f23262j;

    public g(View view) {
        super(view);
        this.f23259e = view.findViewById(R.id.edge_settings_layout);
        this.f23260h = (MaskingPreview) view.findViewById(R.id.panel_preview_image);
        this.f23262j = (TextView) view.findViewById(R.id.panel_label_text);
        this.f23261i = view.findViewById(R.id.uninstall);
    }
}
