package d7;

import android.view.View;
import android.view.ViewTreeObserver;
import com.google.android.material.floatingactionbutton.FloatingActionButton;
import com.google.android.material.transformation.ExpandableBehavior;

/* JADX INFO: loaded from: classes.dex */
public final class a implements ViewTreeObserver.OnPreDrawListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ View f8360e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f8361h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ p6.a f8362i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ ExpandableBehavior f8363j;

    public a(ExpandableBehavior expandableBehavior, View view, int i6, p6.a aVar) {
        this.f8363j = expandableBehavior;
        this.f8360e = view;
        this.f8361h = i6;
        this.f8362i = aVar;
    }

    @Override // android.view.ViewTreeObserver.OnPreDrawListener
    public final boolean onPreDraw() {
        View view = this.f8360e;
        view.getViewTreeObserver().removeOnPreDrawListener(this);
        ExpandableBehavior expandableBehavior = this.f8363j;
        if (expandableBehavior.f5439a == this.f8361h) {
            Object obj = this.f8362i;
            expandableBehavior.t((View) obj, view, ((FloatingActionButton) obj).f5216u.f24595a, false);
        }
        return false;
    }
}
