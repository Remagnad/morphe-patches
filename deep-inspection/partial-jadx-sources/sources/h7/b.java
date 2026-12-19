package h7;

import android.database.ContentObserver;

/* JADX INFO: loaded from: classes.dex */
public final class b extends ContentObserver {
    public b() {
        super(null);
    }

    @Override // android.database.ContentObserver
    public final void onChange(boolean z2) {
        super.onChange(z2);
        synchronized (c.class) {
            c.f12790g = null;
            c.f12786c = null;
            c.f12787d = null;
            c.f12788e = null;
            c.f12789f = null;
        }
    }
}
