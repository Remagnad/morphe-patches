package g;

import android.net.Uri;
import d0.g;
import d0.h;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import w6.u;
import xn.s;

/* JADX INFO: loaded from: classes.dex */
public abstract class b {
    public b() {
    }

    public abstract boolean a(h hVar, d0.d dVar);

    public abstract boolean b(h hVar, Object obj, Object obj2);

    public abstract boolean c(h hVar, g gVar, g gVar2);

    public abstract Method d(Class cls, Field field);

    public abstract Constructor e(Class cls);

    public abstract Uri f();

    public abstract void g(float f10, float f11, u uVar);

    public abstract int h();

    public abstract String[] i(Class cls);

    public abstract String j();

    public abstract String k();

    public int l(int i6, CharSequence charSequence) {
        int length = charSequence.length();
        s.i(i6, length);
        while (i6 < length) {
            if (n(charSequence.charAt(i6))) {
                return i6;
            }
            i6++;
        }
        return -1;
    }

    public abstract boolean m(Class cls);

    public abstract boolean n(char c3);

    public abstract void o(g gVar, g gVar2);

    public abstract void p(g gVar, Thread thread);

    public /* synthetic */ b(com.honeyspace.ui.common.parser.a aVar) {
    }

    public /* synthetic */ b(a aVar) {
    }

    public /* synthetic */ b(Object obj) {
    }
}
