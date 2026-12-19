package on;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f19542e;

    public a(String str, Object... objArr) {
        this.f19542e = c.k(str, objArr);
    }

    public abstract void a();

    @Override // java.lang.Runnable
    public final void run() {
        String name = Thread.currentThread().getName();
        Thread.currentThread().setName(this.f19542e);
        try {
            a();
        } finally {
            Thread.currentThread().setName(name);
        }
    }
}
