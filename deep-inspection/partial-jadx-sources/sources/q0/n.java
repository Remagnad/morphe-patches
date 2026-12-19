package q0;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import androidx.picker.widget.u;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.t2;
import androidx.viewpager2.widget.ViewPager2;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.search.plugin.honeyboard.PluginHoneyBoardAdapter;
import com.honeyspace.ui.common.pageindicator.PageIndicatorView;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFullFolderContainer;
import com.samsung.app.honeyspace.edge.controller.CocktailBarUiController;
import eb.c3;
import ie.x;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class n implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20477e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f20478h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f20479i;

    public /* synthetic */ n(int i6, int i10, Object obj) {
        this.f20477e = i10;
        this.f20479i = obj;
        this.f20478h = i6;
    }

    @Override // java.lang.Runnable
    public final void run() {
        View view;
        int i6 = this.f20477e;
        int i10 = this.f20478h;
        Object obj = this.f20479i;
        switch (i6) {
            case 0:
                ((gi.k) obj).J(i10);
                break;
            case 1:
                int i11 = u.f2768t;
                ((x0.a) obj).accept(Integer.valueOf(i10));
                break;
            case 2:
                PluginHoneyBoardAdapter.collapseView$lambda$2$lambda$1((RecyclerView) obj, i10);
                break;
            case 3:
                ViewPager2 viewPager2 = (ViewPager2) obj;
                int i12 = t9.n.f22936j;
                gi.k.m(viewPager2, "$viewPager");
                View childAt = viewPager2.getChildAt(0);
                gi.k.k(childAt, "null cannot be cast to non-null type androidx.recyclerview.widget.RecyclerView");
                t2 t2VarFindViewHolderForAdapterPosition = ((RecyclerView) childAt).findViewHolderForAdapterPosition(i10);
                if (t2VarFindViewHolderForAdapterPosition != null) {
                    View view2 = t2VarFindViewHolderForAdapterPosition.itemView;
                    gi.k.l(view2, "holder.itemView");
                    view2.measure(View.MeasureSpec.makeMeasureSpec(view2.getWidth(), 1073741824), View.MeasureSpec.makeMeasureSpec(view2.getHeight(), 0));
                    if (viewPager2.getLayoutParams().height != view2.getMeasuredHeight()) {
                        ViewGroup.LayoutParams layoutParams = viewPager2.getLayoutParams();
                        gi.k.l(layoutParams, "viewPager.layoutParams");
                        layoutParams.height = view2.getMeasuredHeight();
                        viewPager2.setLayoutParams(layoutParams);
                    }
                }
                break;
            case 4:
                PageIndicatorView.updateState$lambda$6(i10, (PageIndicatorView) obj);
                break;
            case 5:
                OpenFullFolderContainer openFullFolderContainer = (OpenFullFolderContainer) obj;
                int i13 = OpenFullFolderContainer.w;
                gi.k.m(openFullFolderContainer, "this$0");
                openFullFolderContainer.f6818v = BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(openFullFolderContainer), null, null, new c3(openFullFolderContainer, i10, null), 3, null);
                break;
            case 6:
                x xVar = (x) obj;
                int i14 = x.f14513z;
                gi.k.m(xVar, "this$0");
                t2 t2VarFindViewHolderForLayoutPosition = xVar.findViewHolderForLayoutPosition(i10);
                if (t2VarFindViewHolderForLayoutPosition != null && (view = t2VarFindViewHolderForLayoutPosition.itemView) != null) {
                    view.requestFocus();
                    break;
                }
                break;
            default:
                CocktailBarUiController.lambda$onTrimMemory$1((Context) obj, i10);
                break;
        }
    }

    public /* synthetic */ n(int i6, PageIndicatorView pageIndicatorView) {
        this.f20477e = 4;
        this.f20478h = i6;
        this.f20479i = pageIndicatorView;
    }
}
