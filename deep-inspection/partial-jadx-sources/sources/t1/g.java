package t1;

import androidx.recyclerview.widget.m1;
import z6.n;

/* JADX INFO: loaded from: classes.dex */
public final class g extends m1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f22712a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f22713b;

    public /* synthetic */ g(int i6, Object obj) {
        this.f22712a = i6;
        this.f22713b = obj;
    }

    @Override // androidx.recyclerview.widget.m1
    public final void a() {
        int i6 = this.f22712a;
        Object obj = this.f22713b;
        switch (i6) {
            case 0:
                ((h) obj).notifyDataSetChanged();
                break;
            case 1:
                ((n) obj).b();
                break;
            default:
                ((o7.b) obj).notifyDataSetChanged();
                break;
        }
    }

    @Override // androidx.recyclerview.widget.m1
    public final void b(int i6, int i10, Object obj) {
        int i11 = this.f22712a;
        Object obj2 = this.f22713b;
        switch (i11) {
            case 0:
                h hVar = (h) obj2;
                hVar.notifyItemRangeChanged(hVar.f22715h.size() + i6, i10, obj);
                break;
            case 1:
                ((n) obj2).b();
                break;
            default:
                g(i6, i10);
                break;
        }
    }

    @Override // androidx.recyclerview.widget.m1
    public final void c(int i6, int i10) {
        int i11 = this.f22712a;
        Object obj = this.f22713b;
        switch (i11) {
            case 0:
                h hVar = (h) obj;
                hVar.notifyItemRangeInserted(hVar.f22715h.size() + i6, i10);
                break;
            case 1:
                ((n) obj).b();
                break;
            default:
                o7.b bVar = (o7.b) obj;
                if (bVar.f18602h != null) {
                    i6++;
                }
                bVar.notifyItemRangeInserted(i6, i10);
                break;
        }
    }

    @Override // androidx.recyclerview.widget.m1
    public final void d(int i6, int i10) {
        int i11 = this.f22712a;
        Object obj = this.f22713b;
        switch (i11) {
            case 0:
                h hVar = (h) obj;
                an.b it = k9.c.X0(hVar.f22715h.size(), hVar.f22715h.size() + 1).iterator();
                while (it.f538i) {
                    int iA = it.a();
                    hVar.notifyItemMoved(i6 + iA, iA + i10);
                }
                break;
            case 1:
                ((n) obj).b();
                break;
            default:
                o7.b bVar = (o7.b) obj;
                if (bVar.f18602h != null) {
                    i6++;
                    i10++;
                }
                bVar.notifyItemMoved(i6 + 0, i10 + 0);
                break;
        }
    }

    @Override // androidx.recyclerview.widget.m1
    public final void e(int i6, int i10) {
        int i11 = this.f22712a;
        Object obj = this.f22713b;
        switch (i11) {
            case 0:
                h hVar = (h) obj;
                hVar.notifyItemRangeRemoved(hVar.f22715h.size() + i6, i10);
                break;
            case 1:
                ((n) obj).b();
                break;
            default:
                o7.b bVar = (o7.b) obj;
                if (bVar.f18602h != null) {
                    i6++;
                }
                bVar.notifyItemRangeRemoved(i6, i10);
                break;
        }
    }

    public final void g(int i6, int i10) {
        int i11 = this.f22712a;
        Object obj = this.f22713b;
        switch (i11) {
            case 0:
                h hVar = (h) obj;
                hVar.notifyItemRangeChanged(hVar.f22715h.size() + i6, i10);
                break;
            case 1:
                ((n) obj).b();
                break;
            default:
                o7.b bVar = (o7.b) obj;
                if (bVar.f18602h != null) {
                    i6++;
                }
                bVar.notifyItemRangeChanged(i6, i10);
                break;
        }
    }
}
