package t1;

import android.content.Context;
import android.view.ViewGroup;
import androidx.recyclerview.widget.t2;
import com.sec.android.app.launcher.R;
import v1.j;
import v1.k;

/* JADX INFO: loaded from: classes.dex */
public final class f extends c {
    public f(Context context) {
        super(context);
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemViewType(int i6) {
        p2.h hVar = (p2.h) this.f22700h.get(i6);
        if (hVar instanceof p2.f) {
            return 260;
        }
        if (!(hVar instanceof p2.c)) {
            return 257;
        }
        p2.c cVar = (p2.c) hVar;
        if (cVar.d() == 2) {
            return 258;
        }
        return cVar.d() == 3 ? 259 : 257;
    }

    @Override // androidx.recyclerview.widget.k1
    public final t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        if (i6 == 260) {
            return new k(c.c(viewGroup, R.layout.picker_app_text));
        }
        if (i6 == 258) {
            return new v1.e(c.c(viewGroup, R.layout.picker_app_grid_item_view));
        }
        return i6 == 259 ? new v1.f(c.c(viewGroup, R.layout.picker_app_grid_item_view_remove)) : new j(c.c(viewGroup, R.layout.picker_app_grid_item_view));
    }
}
