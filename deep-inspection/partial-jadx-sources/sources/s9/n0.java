package s9;

import android.util.Log;
import androidx.recyclerview.widget.k1;
import com.honeyspace.search.ui.honeypot.presentation.content.animatable.EnterAnimateRecyclerView;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.TimeUnit;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;

/* JADX INFO: loaded from: classes.dex */
public final class n0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ d9.w f22228a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ p0 f22229b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ EnterAnimateRecyclerView f22230c;

    public n0(d9.w wVar, p0 p0Var, EnterAnimateRecyclerView enterAnimateRecyclerView) {
        this.f22228a = wVar;
        this.f22229b = p0Var;
        this.f22230c = enterAnimateRecyclerView;
    }

    public final void a(List list, boolean z2) throws InterruptedException {
        List listW0;
        String str;
        int i6;
        p0 p0Var = this.f22229b;
        if (p0Var.f22250i) {
            ArrayList arrayListX0 = nm.m.X0(list);
            arrayListX0.add(new t9.a("DUMMY", "", null, new ArrayList(), null, 0, 0, 0, null, null, null, null, 6, 0, 0, 0, null, null, "DUMMY", 258036));
            listW0 = nm.m.W0(arrayListX0);
        } else {
            listW0 = list;
        }
        p0Var.f22246e = listW0;
        p0Var.f22247f = z2 ? true : p0Var.f22247f;
        t9.a aVar = (t9.a) nm.m.J0(0, list);
        if (aVar == null || (str = aVar.f22877a) == null) {
            str = "";
        }
        int iHashCode = str.hashCode();
        boolean z3 = iHashCode == -1376196892 ? str.equals("SEARCH_PROGRESS") : !(iHashCode == 0 ? !str.equals("") : !(iHashCode == 146536285 ? str.equals("com.samsung.android.app.galaxyfinder/moreoptions") : iHashCode == 1643076492 && str.equals("SEARCH_MORE")));
        t9.a aVar2 = (t9.a) nm.m.J0(0, list);
        String str2 = aVar2 != null ? aVar2.f22878b : null;
        if (list.isEmpty()) {
            i6 = 0;
        } else {
            Iterator it = list.iterator();
            i6 = 0;
            while (it.hasNext()) {
                if (gi.k.d(((t9.a) it.next()).f22878b, str2) && (i6 = i6 + 1) < 0) {
                    uh.a.j0();
                    throw null;
                }
            }
        }
        long j10 = (z2 || i6 <= 3) && !z3 ? 10L : 150L;
        String str3 = p0Var.f22242a;
        if (z2) {
            CoroutineScopeKt.cancel$default(p0Var.f22252k, null, 1, null);
            CoroutineScope CoroutineScope = CoroutineScopeKt.CoroutineScope(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null).plus(Dispatchers.getDefault()));
            p0Var.f22252k = CoroutineScope;
            Log.d(str3, "onUpdate: new card scope " + CoroutineScope);
        }
        Log.i(str3, "onUpdate: " + list);
        Log.i(str3, "before Latch : ".concat(i4.e.C(p0Var.f22251j)));
        p0Var.f22253l.await(100L, TimeUnit.MILLISECONDS);
        if (p0Var.f22251j == 1) {
            p0Var.a(2);
        }
        k1 adapter = this.f22230c.getAdapter();
        gi.k.k(adapter, "null cannot be cast to non-null type com.honeyspace.search.ui.honeypot.presentation.content.card.CardAdapter");
        t9.b bVar = (t9.b) adapter;
        m0 m0Var = p0Var.f22245d;
        m0Var.getClass();
        m0Var.f22221e = bVar;
        bVar.f22905j = p0Var.f22251j == 3;
        Log.i(str3, "request post");
        p0Var.f22244c.postDelayed(m0Var, j10);
    }
}
