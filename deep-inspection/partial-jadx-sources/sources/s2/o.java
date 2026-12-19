package s2;

import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.view.View;
import androidx.preference.PreferenceFragment;
import androidx.preference.PreferenceFragmentCompat;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.p2;
import androidx.recyclerview.widget.t2;
import androidx.recyclerview.widget.u1;

/* JADX INFO: loaded from: classes.dex */
public final class o extends u1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f21896a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Drawable f21897b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f21898c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f21899d = true;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f21900e;

    public /* synthetic */ o(int i6, Object obj) {
        this.f21896a = i6;
        this.f21900e = obj;
    }

    @Override // androidx.recyclerview.widget.u1
    public final void i(Canvas canvas, RecyclerView recyclerView, p2 p2Var) {
        c0 c0Var;
        int i6;
        c0 c0Var2;
        int i10;
        int i11 = this.f21896a;
        Object obj = this.f21900e;
        switch (i11) {
            case 0:
                int childCount = recyclerView.getChildCount();
                int width = recyclerView.getWidth();
                for (int i12 = 0; i12 < childCount; i12++) {
                    View childAt = recyclerView.getChildAt(i12);
                    t2 childViewHolder = recyclerView.getChildViewHolder(childAt);
                    if (childViewHolder instanceof c0) {
                        c0Var2 = (c0) childViewHolder;
                        i10 = c0Var2.f21865l;
                    } else {
                        c0Var2 = null;
                        i10 = 0;
                    }
                    int height = childAt.getHeight() + ((int) childAt.getY());
                    if (this.f21897b != null && l(recyclerView, childAt)) {
                        this.f21897b.setBounds(i10, height, width, this.f21898c + height);
                        this.f21897b.draw(canvas);
                    }
                    PreferenceFragment preferenceFragment = (PreferenceFragment) obj;
                    if (preferenceFragment.f3016p && c0Var2 != null && c0Var2.f21867n) {
                        if (c0Var2.f21868o) {
                            preferenceFragment.f3014n.d(c0Var2.f21866m);
                            preferenceFragment.f3014n.a(childAt, canvas);
                        } else {
                            preferenceFragment.f3012l.d(c0Var2.f21866m);
                            preferenceFragment.f3012l.a(childAt, canvas);
                        }
                    }
                }
                PreferenceFragment preferenceFragment2 = (PreferenceFragment) obj;
                if (preferenceFragment2.f3016p) {
                    i.b bVar = preferenceFragment2.f3013m;
                    canvas.getClipBounds(bVar.f13994h);
                    bVar.b(canvas);
                }
                break;
            default:
                int childCount2 = recyclerView.getChildCount();
                int width2 = recyclerView.getWidth();
                for (int i13 = 0; i13 < childCount2; i13++) {
                    View childAt2 = recyclerView.getChildAt(i13);
                    t2 childViewHolder2 = recyclerView.getChildViewHolder(childAt2);
                    if (childViewHolder2 instanceof c0) {
                        c0Var = (c0) childViewHolder2;
                        i6 = c0Var.f21865l;
                    } else {
                        c0Var = null;
                        i6 = 0;
                    }
                    PreferenceFragmentCompat preferenceFragmentCompat = (PreferenceFragmentCompat) obj;
                    boolean z2 = preferenceFragmentCompat.getResources().getConfiguration().getLayoutDirection() == 1;
                    int height2 = childAt2.getHeight() + ((int) childAt2.getY());
                    if (this.f21897b != null && l(recyclerView, childAt2)) {
                        if (z2) {
                            this.f21897b.setBounds(0, height2, width2 - i6, this.f21898c + height2);
                        } else {
                            this.f21897b.setBounds(i6, height2, width2, this.f21898c + height2);
                        }
                        this.f21897b.draw(canvas);
                    }
                    if (preferenceFragmentCompat.f3033q && c0Var != null && c0Var.f21867n) {
                        if (c0Var.f21868o) {
                            preferenceFragmentCompat.f3031o.d(c0Var.f21866m);
                            preferenceFragmentCompat.f3031o.a(childAt2, canvas);
                        } else {
                            preferenceFragmentCompat.f3029m.d(c0Var.f21866m);
                            preferenceFragmentCompat.f3029m.a(childAt2, canvas);
                        }
                    }
                }
                PreferenceFragmentCompat preferenceFragmentCompat2 = (PreferenceFragmentCompat) obj;
                if (preferenceFragmentCompat2.f3033q) {
                    i.b bVar2 = preferenceFragmentCompat2.f3030n;
                    canvas.getClipBounds(bVar2.f13994h);
                    bVar2.b(canvas);
                }
                break;
        }
    }

    public final void j(Drawable drawable) {
        int i6 = this.f21896a;
        Object obj = this.f21900e;
        switch (i6) {
            case 0:
                if (drawable != null) {
                    this.f21898c = drawable.getIntrinsicHeight();
                } else {
                    this.f21898c = 0;
                }
                this.f21897b = drawable;
                ((PreferenceFragment) obj).f3009i.invalidateItemDecorations();
                break;
            default:
                if (drawable != null) {
                    this.f21898c = drawable.getIntrinsicHeight();
                } else {
                    this.f21898c = 0;
                }
                this.f21897b = drawable;
                ((PreferenceFragmentCompat) obj).f3025i.invalidateItemDecorations();
                break;
        }
    }

    public final void k(int i6) {
        int i10 = this.f21896a;
        Object obj = this.f21900e;
        switch (i10) {
            case 0:
                this.f21898c = i6;
                ((PreferenceFragment) obj).f3009i.invalidateItemDecorations();
                break;
            default:
                this.f21898c = i6;
                ((PreferenceFragmentCompat) obj).f3025i.invalidateItemDecorations();
                break;
        }
    }

    public final boolean l(RecyclerView recyclerView, View view) {
        switch (this.f21896a) {
            case 0:
                t2 childViewHolder = recyclerView.getChildViewHolder(view);
                if (!((childViewHolder instanceof c0) && ((c0) childViewHolder).f21864k)) {
                    return false;
                }
                boolean z2 = this.f21899d;
                int iIndexOfChild = recyclerView.indexOfChild(view);
                if (iIndexOfChild >= recyclerView.getChildCount() - 1) {
                    return z2;
                }
                t2 childViewHolder2 = recyclerView.getChildViewHolder(recyclerView.getChildAt(iIndexOfChild + 1));
                return (childViewHolder2 instanceof c0) && ((c0) childViewHolder2).f21863j;
            default:
                t2 childViewHolder3 = recyclerView.getChildViewHolder(view);
                if (!((childViewHolder3 instanceof c0) && ((c0) childViewHolder3).f21864k)) {
                    return false;
                }
                boolean z3 = this.f21899d;
                int iIndexOfChild2 = recyclerView.indexOfChild(view);
                if (iIndexOfChild2 >= recyclerView.getChildCount() - 1) {
                    return z3;
                }
                t2 childViewHolder4 = recyclerView.getChildViewHolder(recyclerView.getChildAt(iIndexOfChild2 + 1));
                return (childViewHolder4 instanceof c0) && ((c0) childViewHolder4).f21863j;
        }
    }
}
