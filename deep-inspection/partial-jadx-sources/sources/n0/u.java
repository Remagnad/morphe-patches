package n0;

import android.content.Context;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class u implements Iterable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f17996e = new ArrayList();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Context f17997h;

    public u(Context context) {
        this.f17997h = context;
    }

    @Override // java.lang.Iterable
    public final Iterator iterator() {
        return this.f17996e.iterator();
    }
}
