package w3;

import android.view.View;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.x1;
import androidx.viewpager2.widget.ViewPager2;
import java.util.ArrayList;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class c extends k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24631a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f24632b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Object f24633c;

    public c(t9.n nVar, ViewPager2 viewPager2) {
        this.f24632b = nVar;
        this.f24633c = viewPager2;
    }

    @Override // w3.k
    public final void a(int i6) {
    }

    @Override // w3.k
    public final void b(int i6, float f10, int i10) {
        switch (this.f24631a) {
            case 0:
                if (((m) this.f24633c) == null) {
                    return;
                }
                float f11 = -f10;
                int i11 = 0;
                while (true) {
                    LinearLayoutManager linearLayoutManager = (LinearLayoutManager) this.f24632b;
                    if (i11 >= linearLayoutManager.A()) {
                        return;
                    }
                    View viewZ = linearLayoutManager.z(i11);
                    if (viewZ == null) {
                        throw new IllegalStateException(String.format(Locale.US, "LayoutManager returned a null child at pos %d/%d while transforming pages", Integer.valueOf(i11), Integer.valueOf(linearLayoutManager.A())));
                    }
                    ((m) this.f24633c).a(viewZ, (x1.K(viewZ) - i6) + f11);
                    i11++;
                }
                break;
            default:
                return;
        }
    }

    @Override // w3.k
    public final void c(int i6) {
        um.a aVar;
        switch (this.f24631a) {
            case 0:
                break;
            default:
                t9.n nVar = (t9.n) this.f24632b;
                ViewPager2 viewPager2 = (ViewPager2) this.f24633c;
                gi.k.l(viewPager2, "this@apply");
                int i10 = t9.n.f22936j;
                nVar.getClass();
                viewPager2.post(new q0.n(i6, 3, viewPager2));
                ArrayList arrayList = nVar.f22938i.f24379e;
                if (i6 < arrayList.size() && (aVar = ((u9.c) arrayList.get(i6)).A) != null) {
                    aVar.mo181invoke();
                    break;
                }
                break;
        }
    }

    public c(LinearLayoutManager linearLayoutManager) {
        this.f24632b = linearLayoutManager;
    }
}
