package md;

import android.os.UserHandle;
import com.honeyspace.core.repository.o0;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class x extends kotlin.jvm.internal.j implements um.e {
    public x(n nVar) {
        super(2, nVar, n.class, "removeKey", "removeKey(Ljava/lang/String;Landroid/os/UserHandle;)V");
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        String str = (String) obj;
        UserHandle userHandle = (UserHandle) obj2;
        gi.k.m(str, "p0");
        gi.k.m(userHandle, "p1");
        n nVar = (n) this.receiver;
        nVar.getClass();
        nVar.f17812l.removeIf(new com.honeyspace.ui.common.widget.d(26, new o0(str, userHandle, 4)));
        return mm.n.f17980a;
    }
}
