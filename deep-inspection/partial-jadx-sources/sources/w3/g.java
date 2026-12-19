package w3;

import androidx.viewpager2.widget.ViewPager2;
import java.util.ArrayList;
import java.util.ConcurrentModificationException;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class g extends k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24652a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f24653b;

    public /* synthetic */ g(ViewPager2 viewPager2, int i6) {
        this.f24652a = i6;
        this.f24653b = viewPager2;
    }

    @Override // w3.k
    public final void a(int i6) {
        int i10 = this.f24652a;
        Object obj = this.f24653b;
        switch (i10) {
            case 0:
                if (i6 == 0) {
                    ((ViewPager2) obj).d();
                    return;
                }
                return;
            case 1:
            default:
                return;
            case 2:
                try {
                    Iterator it = ((List) obj).iterator();
                    while (it.hasNext()) {
                        ((k) it.next()).a(i6);
                    }
                    return;
                } catch (ConcurrentModificationException e3) {
                    throw new IllegalStateException("Adding and removing callbacks during dispatch to callbacks is not supported", e3);
                }
        }
    }

    @Override // w3.k
    public final void b(int i6, float f10, int i10) {
        switch (this.f24652a) {
            case 2:
                try {
                    Iterator it = ((List) this.f24653b).iterator();
                    while (it.hasNext()) {
                        ((k) it.next()).b(i6, f10, i10);
                    }
                    return;
                } catch (ConcurrentModificationException e3) {
                    throw new IllegalStateException("Adding and removing callbacks during dispatch to callbacks is not supported", e3);
                }
            default:
                return;
        }
    }

    @Override // w3.k
    public final void c(int i6) {
        int i10 = this.f24652a;
        Object obj = this.f24653b;
        switch (i10) {
            case 0:
                ViewPager2 viewPager2 = (ViewPager2) obj;
                if (viewPager2.f3601j != i6) {
                    viewPager2.f3601j = i6;
                    viewPager2.f3616z.w();
                    return;
                }
                return;
            case 1:
                ViewPager2 viewPager3 = (ViewPager2) obj;
                viewPager3.clearFocus();
                if (viewPager3.hasFocus()) {
                    viewPager3.f3607p.requestFocus(2);
                    return;
                }
                return;
            default:
                try {
                    Iterator it = ((List) obj).iterator();
                    while (it.hasNext()) {
                        ((k) it.next()).c(i6);
                    }
                    return;
                } catch (ConcurrentModificationException e3) {
                    throw new IllegalStateException("Adding and removing callbacks during dispatch to callbacks is not supported", e3);
                }
        }
    }

    public g() {
        this.f24652a = 2;
        this.f24653b = new ArrayList(3);
    }
}
