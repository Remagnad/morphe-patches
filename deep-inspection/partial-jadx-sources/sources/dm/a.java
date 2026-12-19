package dm;

import android.view.View;
import android.widget.ScrollView;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements View.OnScrollChangeListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ b f9096a;

    public a(b bVar) {
        this.f9096a = bVar;
    }

    @Override // android.view.View.OnScrollChangeListener
    public final void onScrollChange(View view, int i6, int i10, int i11, int i12) {
        b bVar = this.f9096a;
        ScrollView scrollView = bVar.f9098h.getScrollView();
        if (scrollView != null) {
            if (scrollView.getChildAt(scrollView.getChildCount() - 1).getBottom() <= bVar.getResources().getDimensionPixelSize(R.dimen.sswl_scroll_bottom_margin_ignored) + scrollView.getScrollY() + scrollView.getHeight()) {
                scrollView.getHeight();
            }
        }
    }
}
