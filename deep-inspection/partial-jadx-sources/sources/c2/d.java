package c2;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.util.TypedValue;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.p2;
import androidx.recyclerview.widget.u1;
import com.sec.android.app.launcher.R;
import gi.k;
import s9.p0;

/* JADX INFO: loaded from: classes.dex */
public final class d extends u1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f3957a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f3958b;

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public d(Context context) {
        this(context, (Object) null);
        k.m(context, "context");
    }

    @Override // androidx.recyclerview.widget.u1
    public final void f(Rect rect, View view, RecyclerView recyclerView, p2 p2Var) {
        switch (this.f3957a) {
            case 1:
                k.m(rect, "outRect");
                k.m(view, "view");
                k.m(recyclerView, "parent");
                k.m(p2Var, "state");
                super.f(rect, view, recyclerView, p2Var);
                rect.bottom = view.getContext().getResources().getDimensionPixelOffset(R.dimen.common_card_divider_height);
                break;
            default:
                super.f(rect, view, recyclerView, p2Var);
                break;
        }
    }

    @Override // androidx.recyclerview.widget.u1
    public final void i(Canvas canvas, RecyclerView recyclerView, p2 p2Var) {
        switch (this.f3957a) {
            case 0:
                k.m(canvas, "c");
                k.m(recyclerView, "parent");
                k.m(p2Var, "state");
                i.b bVar = (i.b) this.f3958b;
                canvas.getClipBounds(bVar.f13994h);
                bVar.b(canvas);
                break;
        }
    }

    public d(Context context, int i6) {
        k.m(context, "context");
        TypedValue typedValue = new TypedValue();
        context.getTheme().resolveAttribute(R.attr.roundedCornerColor, typedValue, true);
        i.b bVar = new i.b(context, false);
        Resources resources = context.getResources();
        k.l(resources, "context.resources");
        int i10 = typedValue.resourceId;
        bVar.d(i6);
        if (bVar.f13993g != 0 && i10 > 0) {
            bVar.c(bVar.f13993g, resources.getColor(i10, null));
        }
        this.f3958b = bVar;
    }

    public /* synthetic */ d(Context context, Object obj) {
        this(context, 15);
    }

    public d(p0 p0Var) {
        this.f3958b = p0Var;
    }
}
