package tj;

import android.view.View;
import android.widget.TextView;
import androidx.recyclerview.widget.t2;
import com.samsung.app.honeyspace.edge.cocktailsettings.view.widget.MaskingPreview;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends t2 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final MaskingPreview f23249e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final TextView f23250h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final View f23251i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final View f23252j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final View f23253k;

    public e(View view) {
        super(view);
        this.f23249e = (MaskingPreview) view.findViewById(R.id.image);
        this.f23250h = (TextView) view.findViewById(R.id.label);
        this.f23251i = view.findViewById(R.id.reorder);
        this.f23252j = view.findViewById(R.id.selected_bg);
        this.f23253k = view.findViewById(R.id.shadow_bg);
    }
}
