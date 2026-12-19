package h3;

import android.os.Bundle;
import com.honeyspace.common.constants.ParserConstants;
import f.q;
import gi.k;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;
import m.g;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f12643b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Bundle f12644c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f12645d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public q f12646e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final g f12642a = new g();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f12647f = true;

    public final Bundle a(String str) {
        k.m(str, "key");
        if (!this.f12645d) {
            throw new IllegalStateException("You can consumeRestoredStateForKey only after super.onCreate of corresponding component".toString());
        }
        Bundle bundle = this.f12644c;
        if (bundle == null) {
            return null;
        }
        Bundle bundle2 = bundle != null ? bundle.getBundle(str) : null;
        Bundle bundle3 = this.f12644c;
        if (bundle3 != null) {
            bundle3.remove(str);
        }
        Bundle bundle4 = this.f12644c;
        boolean z2 = false;
        if (bundle4 != null && !bundle4.isEmpty()) {
            z2 = true;
        }
        if (!z2) {
            this.f12644c = null;
        }
        return bundle2;
    }

    public final c b() {
        String str;
        c cVar;
        Iterator it = this.f12642a.iterator();
        do {
            m.e eVar = (m.e) it;
            if (!eVar.hasNext()) {
                return null;
            }
            Map.Entry entry = (Map.Entry) eVar.next();
            k.l(entry, ParserConstants.ATTR_COMPONENTS);
            str = (String) entry.getKey();
            cVar = (c) entry.getValue();
        } while (!k.d(str, "androidx.lifecycle.internal.SavedStateHandlesProvider"));
        return cVar;
    }

    public final void c(String str, c cVar) {
        k.m(str, "key");
        k.m(cVar, "provider");
        if (!(((c) this.f12642a.t(str, cVar)) == null)) {
            throw new IllegalArgumentException("SavedStateProvider with the given key is already registered".toString());
        }
    }

    public final void d(Class cls) {
        if (!this.f12647f) {
            throw new IllegalStateException("Can not perform this action after onSaveInstanceState".toString());
        }
        q qVar = this.f12646e;
        if (qVar == null) {
            qVar = new q(this);
        }
        this.f12646e = qVar;
        try {
            cls.getDeclaredConstructor(new Class[0]);
            q qVar2 = this.f12646e;
            if (qVar2 != null) {
                ((Set) qVar2.f10095b).add(cls.getName());
            }
        } catch (NoSuchMethodException e3) {
            throw new IllegalArgumentException("Class " + cls.getSimpleName() + " must have default constructor in order to be automatically recreated", e3);
        }
    }
}
