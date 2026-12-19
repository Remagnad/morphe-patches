package w3;

import androidx.viewpager2.widget.ViewPager2;

/* JADX INFO: loaded from: classes.dex */
public final class f extends i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24650a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f24651b;

    public /* synthetic */ f(int i6, Object obj) {
        this.f24650a = i6;
        this.f24651b = obj;
    }

    @Override // androidx.recyclerview.widget.m1
    public final void a() {
        int i6 = this.f24650a;
        Object obj = this.f24651b;
        switch (i6) {
            case 0:
                ViewPager2 viewPager2 = (ViewPager2) obj;
                viewPager2.f3602k = true;
                viewPager2.f3609r.f24648l = true;
                break;
            default:
                ((l) obj).w();
                break;
        }
    }
}
