package d4;

import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class c implements b {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final List f8278e;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public n4.a f8280i = null;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public float f8281j = -1.0f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public n4.a f8279h = a(0.0f);

    public c(List list) {
        this.f8278e = list;
    }

    public final n4.a a(float f10) {
        List list = this.f8278e;
        n4.a aVar = (n4.a) list.get(list.size() - 1);
        if (f10 >= aVar.b()) {
            return aVar;
        }
        int size = list.size() - 2;
        while (true) {
            boolean z2 = false;
            if (size < 1) {
                return (n4.a) list.get(0);
            }
            n4.a aVar2 = (n4.a) list.get(size);
            if (this.f8279h != aVar2) {
                if (f10 >= aVar2.b() && f10 < aVar2.a()) {
                    z2 = true;
                }
                if (z2) {
                    return aVar2;
                }
            }
            size--;
        }
    }

    @Override // d4.b
    public final boolean e(float f10) {
        n4.a aVar = this.f8280i;
        n4.a aVar2 = this.f8279h;
        if (aVar == aVar2 && this.f8281j == f10) {
            return true;
        }
        this.f8280i = aVar2;
        this.f8281j = f10;
        return false;
    }

    @Override // d4.b
    public final n4.a f() {
        return this.f8279h;
    }

    @Override // d4.b
    public final boolean g(float f10) {
        n4.a aVar = this.f8279h;
        if (f10 >= aVar.b() && f10 < aVar.a()) {
            return !this.f8279h.c();
        }
        this.f8279h = a(f10);
        return true;
    }

    @Override // d4.b
    public final float getEndProgress() {
        List list = this.f8278e;
        return ((n4.a) list.get(list.size() - 1)).a();
    }

    @Override // d4.b
    public final boolean isEmpty() {
        return false;
    }

    @Override // d4.b
    public final float j() {
        return ((n4.a) this.f8278e.get(0)).b();
    }
}
