package z6;

import androidx.recyclerview.widget.k1;
import androidx.viewpager2.widget.ViewPager2;
import com.google.android.material.tabs.TabLayout;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TabLayout f26257a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ViewPager2 f26258b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final k f26259c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public k1 f26260d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f26261e;

    public n(TabLayout tabLayout, ViewPager2 viewPager2, k kVar) {
        this.f26257a = tabLayout;
        this.f26258b = viewPager2;
        this.f26259c = kVar;
    }

    public final void a() {
        if (this.f26261e) {
            throw new IllegalStateException("TabLayoutMediator is already attached");
        }
        ViewPager2 viewPager2 = this.f26258b;
        k1 adapter = viewPager2.getAdapter();
        this.f26260d = adapter;
        if (adapter == null) {
            throw new IllegalStateException("TabLayoutMediator attached before ViewPager2 has an adapter");
        }
        this.f26261e = true;
        TabLayout tabLayout = this.f26257a;
        ((List) viewPager2.f3600i.f24653b).add(new l(tabLayout));
        tabLayout.c(new m(viewPager2, true));
        this.f26260d.registerAdapterDataObserver(new t1.g(1, this));
        b();
        tabLayout.s(viewPager2.getCurrentItem(), 0.0f, true, true);
    }

    public final void b() {
        TabLayout tabLayout = this.f26257a;
        tabLayout.o();
        k1 k1Var = this.f26260d;
        if (k1Var != null) {
            int itemCount = k1Var.getItemCount();
            for (int i6 = 0; i6 < itemCount; i6++) {
                g gVarM = tabLayout.m();
                this.f26259c.b(gVarM, i6);
                tabLayout.d(gVarM, tabLayout.f5256j.size(), false);
            }
            if (itemCount > 0) {
                int iMin = Math.min(this.f26258b.getCurrentItem(), tabLayout.getTabCount() - 1);
                if (iMin != tabLayout.getSelectedTabPosition()) {
                    tabLayout.q(tabLayout.l(iMin), true);
                }
            }
        }
    }
}
