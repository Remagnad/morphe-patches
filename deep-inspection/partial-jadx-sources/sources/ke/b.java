package ke;

import android.content.Context;
import android.graphics.Rect;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.p2;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends d {
    public b(Context context) {
        super(context);
    }

    @Override // androidx.recyclerview.widget.u1
    public final void f(Rect rect, View view, RecyclerView recyclerView, p2 p2Var) {
        k.m(rect, "outRect");
        k.m(view, "view");
        k.m(recyclerView, "parent");
        k.m(p2Var, "state");
        rect.set(0, 0, ((RecentStyler) this.f16466e.getValue()).getRecent().getValue().getPageSpacing(), 0);
    }
}
