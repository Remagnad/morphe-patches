package z6;

import com.google.android.material.tabs.TabLayout;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class l extends w3.k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final WeakReference f26252a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f26254c = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f26253b = 0;

    public l(TabLayout tabLayout) {
        this.f26252a = new WeakReference(tabLayout);
    }

    @Override // w3.k
    public final void a(int i6) {
        this.f26253b = this.f26254c;
        this.f26254c = i6;
    }

    @Override // w3.k
    public final void b(int i6, float f10, int i10) {
        TabLayout tabLayout = (TabLayout) this.f26252a.get();
        if (tabLayout != null) {
            int i11 = this.f26254c;
            tabLayout.s(i6, f10, i11 != 2 || this.f26253b == 1, (i11 == 2 && this.f26253b == 0) ? false : true);
        }
    }

    @Override // w3.k
    public final void c(int i6) {
        TabLayout tabLayout = (TabLayout) this.f26252a.get();
        if (tabLayout == null || tabLayout.getSelectedTabPosition() == i6 || i6 >= tabLayout.getTabCount()) {
            return;
        }
        int i10 = this.f26254c;
        tabLayout.q(tabLayout.l(i6), i10 == 0 || (i10 == 2 && this.f26253b == 0));
    }
}
