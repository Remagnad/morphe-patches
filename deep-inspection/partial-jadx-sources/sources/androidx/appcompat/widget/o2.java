package androidx.appcompat.widget;

import android.graphics.Rect;
import android.view.View;
import androidx.core.widget.NestedScrollView;
import androidx.preference.PreferenceHeaderFragmentCompat;
import com.google.android.material.bottomappbar.BottomAppBar$Behavior;

/* JADX INFO: loaded from: classes.dex */
public final class o2 implements View.OnLayoutChangeListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f1201e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f1202h;

    public /* synthetic */ o2(int i6, Object obj) {
        this.f1201e = i6;
        this.f1202h = obj;
    }

    @Override // android.view.View.OnLayoutChangeListener
    public final void onLayoutChange(View view, int i6, int i10, int i11, int i12, int i13, int i14, int i15, int i16) {
        int i17 = this.f1201e;
        Object obj = this.f1202h;
        switch (i17) {
            case 0:
                SearchView searchView = (SearchView) obj;
                View view2 = searchView.E;
                if (view2.getWidth() > 1) {
                    Rect rect = new Rect();
                    boolean zA = y4.a(searchView);
                    SearchView.SearchAutoComplete searchAutoComplete = searchView.f838v;
                    if (searchAutoComplete.getDropDownBackground() != null) {
                        searchAutoComplete.getDropDownBackground().getPadding(rect);
                    }
                    searchAutoComplete.setDropDownHorizontalOffset(zA ? -rect.left : 0 - (rect.left + 0));
                    searchAutoComplete.setDropDownWidth(view2.getWidth() + rect.left + rect.right + 0 + 0);
                    if (searchAutoComplete.isPopupShowing()) {
                        searchAutoComplete.showDropDown();
                        return;
                    }
                    return;
                }
                return;
            case 1:
                NestedScrollView nestedScrollView = (NestedScrollView) obj;
                nestedScrollView.post(nestedScrollView.f1680i0);
                return;
            case 2:
                gi.k.m(view, "view");
                view.removeOnLayoutChangeListener(this);
                PreferenceHeaderFragmentCompat preferenceHeaderFragmentCompat = (PreferenceHeaderFragmentCompat) obj;
                s2.u uVar = preferenceHeaderFragmentCompat.f3047e;
                gi.k.j(uVar);
                uVar.b(preferenceHeaderFragmentCompat.k().f14746l && preferenceHeaderFragmentCompat.k().e());
                return;
            case 3:
                ((BottomAppBar$Behavior) obj).getClass();
                throw null;
            case 4:
                gi.k.m(view, "view");
                view.removeOnLayoutChangeListener(this);
                hc.q1.j((hc.q1) obj);
                return;
            default:
                gi.k.m(view, "view");
                view.removeOnLayoutChangeListener(this);
                ((fd.b) obj).g(view);
                return;
        }
    }
}
