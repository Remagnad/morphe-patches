package d9;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import androidx.viewpager2.widget.ViewPager2;
import com.google.android.material.tabs.TabLayout;

/* JADX INFO: loaded from: classes.dex */
public abstract class j1 extends ViewDataBinding {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final /* synthetic */ int f8478i = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final TabLayout f8479e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ViewPager2 f8480h;

    public j1(Object obj, View view, TabLayout tabLayout, ViewPager2 viewPager2) {
        super(obj, view, 0);
        this.f8479e = tabLayout;
        this.f8480h = viewPager2;
    }
}
