package w3;

import android.R;
import android.os.Bundle;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.k1;
import androidx.viewpager2.widget.ViewPager2;
import com.honeyspace.transition.data.AppTransitionParams;
import f.u0;
import java.util.WeakHashMap;
import y0.k0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class l extends w0.h {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final u0 f24654i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final j4.c f24655j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public f f24656k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ ViewPager2 f24657l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(ViewPager2 viewPager2) {
        super(viewPager2);
        this.f24657l = viewPager2;
        int i6 = 22;
        this.f24654i = new u0(i6, this);
        this.f24655j = new j4.c(i6, this);
    }

    public final void n(k1 k1Var) {
        w();
        if (k1Var != null) {
            k1Var.registerAdapterDataObserver(this.f24656k);
        }
    }

    public final void p(k1 k1Var) {
        if (k1Var != null) {
            k1Var.unregisterAdapterDataObserver(this.f24656k);
        }
    }

    public final void s(RecyclerView recyclerView) {
        WeakHashMap weakHashMap = y0.f25901a;
        k0.s(recyclerView, 2);
        this.f24656k = new f(1, this);
        ViewPager2 viewPager2 = this.f24657l;
        if (k0.c(viewPager2) == 0) {
            k0.s(viewPager2, 1);
        }
    }

    public final void t(AccessibilityNodeInfo accessibilityNodeInfo) {
        int itemCount;
        int itemCount2;
        int itemCount3;
        ViewPager2 viewPager2 = this.f24657l;
        if (viewPager2.getAdapter() == null) {
            itemCount = 0;
            itemCount2 = 0;
        } else if (viewPager2.getOrientation() == 1) {
            itemCount = viewPager2.getAdapter().getItemCount();
            itemCount2 = 0;
        } else {
            itemCount2 = viewPager2.getAdapter().getItemCount();
            itemCount = 0;
        }
        accessibilityNodeInfo.setCollectionInfo((AccessibilityNodeInfo.CollectionInfo) androidx.recyclerview.widget.y0.b(itemCount, itemCount2, 0).f3551e);
        k1 adapter = viewPager2.getAdapter();
        if (adapter == null || (itemCount3 = adapter.getItemCount()) == 0 || !viewPager2.f3614x) {
            return;
        }
        if (viewPager2.f3601j > 0) {
            accessibilityNodeInfo.addAction(AppTransitionParams.TransitionParams.FLAG_CROP);
        }
        if (viewPager2.f3601j < itemCount3 - 1) {
            accessibilityNodeInfo.addAction(AppTransitionParams.TransitionParams.FLAG_SCALE);
        }
        accessibilityNodeInfo.setScrollable(true);
    }

    public final void u(int i6, Bundle bundle) {
        if (!(i6 == 8192 || i6 == 4096)) {
            throw new IllegalStateException();
        }
        ViewPager2 viewPager2 = this.f24657l;
        int currentItem = i6 == 8192 ? viewPager2.getCurrentItem() - 1 : viewPager2.getCurrentItem() + 1;
        if (viewPager2.f3614x) {
            viewPager2.c(currentItem, true);
        }
    }

    public final void v(AccessibilityEvent accessibilityEvent) {
        accessibilityEvent.setSource(this.f24657l);
        accessibilityEvent.setClassName("androidx.viewpager.widget.ViewPager");
    }

    public final void w() {
        int itemCount;
        int i6 = R.id.accessibilityActionPageLeft;
        ViewPager2 viewPager2 = this.f24657l;
        y0.h(R.id.accessibilityActionPageLeft, viewPager2);
        y0.f(0, viewPager2);
        y0.h(R.id.accessibilityActionPageRight, viewPager2);
        y0.f(0, viewPager2);
        y0.h(R.id.accessibilityActionPageUp, viewPager2);
        y0.f(0, viewPager2);
        y0.h(R.id.accessibilityActionPageDown, viewPager2);
        y0.f(0, viewPager2);
        if (viewPager2.getAdapter() == null || (itemCount = viewPager2.getAdapter().getItemCount()) == 0 || !viewPager2.f3614x) {
            return;
        }
        int orientation = viewPager2.getOrientation();
        j4.c cVar = this.f24655j;
        u0 u0Var = this.f24654i;
        if (orientation != 0) {
            if (viewPager2.f3601j < itemCount - 1) {
                y0.i(viewPager2, new z0.f(R.id.accessibilityActionPageDown, (String) null), u0Var);
            }
            if (viewPager2.f3601j > 0) {
                y0.i(viewPager2, new z0.f(R.id.accessibilityActionPageUp, (String) null), cVar);
                return;
            }
            return;
        }
        boolean z2 = viewPager2.f3604m.E() == 1;
        int i10 = z2 ? 16908360 : 16908361;
        if (z2) {
            i6 = 16908361;
        }
        if (viewPager2.f3601j < itemCount - 1) {
            y0.i(viewPager2, new z0.f(i10, (String) null), u0Var);
        }
        if (viewPager2.f3601j > 0) {
            y0.i(viewPager2, new z0.f(i6, (String) null), cVar);
        }
    }
}
