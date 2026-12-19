package f3;

import android.os.RemoteException;
import android.util.Log;
import java.util.Set;
import kotlinx.coroutines.channels.Channel;

/* JADX INFO: loaded from: classes.dex */
public final class f extends s {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f10193b = 1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f10194c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(x xVar, String[] strArr) {
        super(strArr);
        this.f10194c = xVar;
    }

    @Override // f3.s
    public final void a(Set set) {
        int i6 = this.f10193b;
        Object obj = this.f10194c;
        switch (i6) {
            case 0:
                gi.k.m(set, "tables");
                ((Channel) obj).mo204trySendJP2dKIU(mm.n.f17980a);
                break;
            default:
                gi.k.m(set, "tables");
                if (!((x) obj).f10298i.get()) {
                    try {
                        q qVar = ((x) obj).f10296g;
                        if (qVar != null) {
                            int i10 = ((x) obj).f10294e;
                            Object[] array = set.toArray(new String[0]);
                            gi.k.k(array, "null cannot be cast to non-null type kotlin.Array<T of kotlin.collections.ArraysKt__ArraysJVMKt.toTypedArray>");
                            qVar.R((String[]) array, i10);
                        }
                    } catch (RemoteException e3) {
                        Log.w("ROOM", "Cannot broadcast invalidation", e3);
                        return;
                    }
                    break;
                }
                break;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(String[] strArr, Channel channel) {
        super(strArr);
        this.f10194c = channel;
    }
}
