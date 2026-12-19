package androidx.datastore.preferences.protobuf;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes.dex */
public abstract class f implements Iterator {
    @Override // java.util.Iterator
    public final Object next() {
        e eVar = (e) this;
        int i6 = eVar.f1757e;
        if (i6 >= eVar.f1758h) {
            throw new NoSuchElementException();
        }
        eVar.f1757e = i6 + 1;
        return Byte.valueOf(eVar.f1759i.w(i6));
    }

    @Override // java.util.Iterator
    public final void remove() {
        throw new UnsupportedOperationException();
    }
}
