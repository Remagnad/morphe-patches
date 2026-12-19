package t9;

import android.view.View;
import androidx.viewpager2.widget.ViewPager2;
import com.google.android.material.tabs.TabLayout;
import d9.j1;
import java.util.ArrayList;
import java.util.List;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class n extends d {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final /* synthetic */ int f22936j = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final j1 f22937h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final v9.c f22938i;

    /* JADX WARN: Illegal instructions before constructor call */
    public n(j1 j1Var) {
        View root = j1Var.getRoot();
        gi.k.l(root, "binding.root");
        super(root);
        this.f22937h = j1Var;
        v9.c cVar = new v9.c();
        this.f22938i = cVar;
        ViewPager2 viewPager2 = j1Var.f8480h;
        viewPager2.setAdapter(cVar);
        ((List) viewPager2.f3600i.f24653b).add(new w3.c(this, viewPager2));
    }

    @Override // t9.d
    public final void r(a aVar, CoroutineScope coroutineScope) {
        gi.k.m(aVar, "card");
        List listF = aVar.f();
        v9.c cVar = this.f22938i;
        cVar.getClass();
        gi.k.m(listF, "newItemList");
        ArrayList arrayList = cVar.f24379e;
        arrayList.clear();
        arrayList.addAll(listF);
        cVar.notifyDataSetChanged();
        j1 j1Var = this.f22937h;
        j1Var.getClass();
        int itemCount = cVar.getItemCount();
        TabLayout tabLayout = j1Var.f8479e;
        ViewPager2 viewPager2 = j1Var.f8480h;
        if (itemCount < 2) {
            viewPager2.setImportantForAccessibility(2);
            tabLayout.setVisibility(4);
        } else {
            viewPager2.setImportantForAccessibility(1);
            new z6.n(tabLayout, viewPager2, new com.android.systemui.plugins.omni.b(8)).a();
        }
        gi.k.l(viewPager2, "viewpager");
        viewPager2.post(new q0.n(getLayoutPosition(), 3, viewPager2));
    }
}
