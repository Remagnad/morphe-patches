package ni;

import android.view.View;
import android.widget.FrameLayout;
import androidx.recyclerview.widget.t2;
import com.honeyspace.sdk.Honey;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends t2 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Honey f18219e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final FrameLayout f18220h;

    public c(View view) {
        super(view);
        View viewFindViewById = view.findViewById(R.id.container);
        k.l(viewFindViewById, "view.findViewById(R.id.container)");
        this.f18220h = (FrameLayout) viewFindViewById;
    }
}
