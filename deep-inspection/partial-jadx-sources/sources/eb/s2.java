package eb;

import android.view.FocusFinder;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.FastRecyclerViewKeyListener;

/* JADX INFO: loaded from: classes2.dex */
public final class s2 extends FastRecyclerViewKeyListener implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final View f9561e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f9562h;

    public s2(View view, hb.i0 i0Var) {
        gi.k.m(i0Var, "viewModel");
        this.f9561e = view;
        this.f9562h = "OpenFolderKeyListener";
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f9562h;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerViewKeyListener
    public final boolean onKeyPressUp(View view, int i6, KeyEvent keyEvent) {
        gi.k.m(view, "view");
        gi.k.m(keyEvent, "keyEvent");
        if (!(view.getParent() instanceof CellLayout)) {
            return false;
        }
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (!(layoutParams instanceof CellLayout.LayoutParams)) {
            return false;
        }
        if (((CellLayout.LayoutParams) layoutParams).getY() > 0) {
            return view.onKeyDown(i6, keyEvent);
        }
        View view2 = this.f9561e;
        if (view2 instanceof ViewGroup) {
            try {
                FocusFinder.getInstance().findNextFocus((ViewGroup) view2, view, 33).requestFocus();
            } catch (IllegalArgumentException unused) {
                LogTagBuildersKt.info(this, "onKeyPressUp IllegalArgumentException: " + view);
            } catch (NullPointerException unused2) {
                LogTagBuildersKt.info(this, "onKeyPressUp NullPointerException: " + view);
            }
        }
        return true;
    }
}
