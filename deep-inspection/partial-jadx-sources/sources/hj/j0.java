package hj;

import android.view.View;
import android.widget.FrameLayout;
import androidx.recyclerview.widget.t2;
import com.honeyspace.sdk.Honey;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class j0 extends t2 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final View f13749e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Honey f13750h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final FrameLayout f13751i;

    public j0(View view) {
        super(view);
        this.f13749e = view;
        View viewFindViewById = view.findViewById(R.id.container);
        gi.k.l(viewFindViewById, "view.findViewById(R.id.container)");
        this.f13751i = (FrameLayout) viewFindViewById;
    }
}
