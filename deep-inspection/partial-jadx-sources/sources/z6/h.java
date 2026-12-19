package z6;

import com.google.android.material.tabs.TabLayout;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class h implements u3.e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final WeakReference f26229a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f26230b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f26231c;

    public h(TabLayout tabLayout) {
        this.f26229a = new WeakReference(tabLayout);
    }

    @Override // u3.e
    public final void a(int i6) {
        this.f26230b = this.f26231c;
        this.f26231c = i6;
    }

    @Override // u3.e
    public final void b(int i6) {
        TabLayout tabLayout = (TabLayout) this.f26229a.get();
        if (tabLayout == null || tabLayout.getSelectedTabPosition() == i6 || i6 >= tabLayout.getTabCount()) {
            return;
        }
        int i10 = this.f26231c;
        tabLayout.q(tabLayout.l(i6), i10 == 0 || (i10 == 2 && this.f26230b == 0));
    }

    @Override // u3.e
    public final void c(int i6, float f10) {
        TabLayout tabLayout = (TabLayout) this.f26229a.get();
        if (tabLayout != null) {
            int i10 = this.f26231c;
            tabLayout.s(i6, f10, i10 != 2 || this.f26230b == 1, (i10 == 2 && this.f26230b == 0) ? false : true);
        }
    }
}
