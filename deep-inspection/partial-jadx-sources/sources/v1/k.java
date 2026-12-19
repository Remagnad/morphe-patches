package v1;

import android.view.View;
import android.widget.TextView;
import com.sec.android.app.launcher.R;
import dn.n;

/* JADX INFO: loaded from: classes.dex */
public final class k extends m {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final TextView f24211i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final TextView f24212j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(View view) {
        super(view);
        gi.k.m(view, "view");
        View viewFindViewById = view.findViewById(R.id.title);
        gi.k.l(viewFindViewById, "view.findViewById(R.id.title)");
        this.f24211i = (TextView) viewFindViewById;
        View viewFindViewById2 = view.findViewById(R.id.label);
        gi.k.l(viewFindViewById2, "view.findViewById(R.id.label)");
        this.f24212j = (TextView) viewFindViewById2;
    }

    @Override // v1.m
    public final void r(p2.h hVar) {
        gi.k.m(hVar, "data");
        if (hVar instanceof p2.f) {
            p2.f fVar = (p2.f) hVar;
            this.f24211i.setText(fVar.f19592a.f18541b);
            String str = fVar.f19593b;
            int i6 = n.s0(str) ? 8 : 0;
            TextView textView = this.f24212j;
            textView.setVisibility(i6);
            textView.setText(str);
        }
        super.r(hVar);
    }
}
