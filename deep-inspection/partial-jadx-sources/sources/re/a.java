package re;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import gi.k;
import ie.a1;
import mm.j;

/* JADX INFO: loaded from: classes2.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j f21651a;

    public a(Context context) {
        this.f21651a = k.G(new a1(context, 3));
    }

    public float a(View view, float f10) {
        float right = ((view.getRight() + view.getLeft()) / 2) + f10;
        Object parent = view.getParent();
        k.k(parent, "null cannot be cast to non-null type android.view.View");
        View view2 = (View) parent;
        float fAbs = Math.abs((view2.getWidth() / 2) - right);
        int width = view2.getWidth();
        ViewGroup.LayoutParams layoutParams = view2.getLayoutParams();
        int iC = width + (layoutParams instanceof ViewGroup.MarginLayoutParams ? y0.j.c((ViewGroup.MarginLayoutParams) layoutParams) : 0);
        ViewGroup.LayoutParams layoutParams2 = view2.getLayoutParams();
        return k9.c.j(fAbs / ((iC + (layoutParams2 instanceof ViewGroup.MarginLayoutParams ? y0.j.b((ViewGroup.MarginLayoutParams) layoutParams2) : 0)) / 2.0f), 0.0f, 1.0f);
    }
}
