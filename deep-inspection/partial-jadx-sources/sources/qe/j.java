package qe;

import android.content.Context;
import androidx.recyclerview.widget.RecyclerView;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.ui.common.taskChangerLayout.RecentStylerEntryPoint;
import dagger.hilt.EntryPoints;
import ie.o0;
import ie.p0;
import ie.q0;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20888e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ k f20889h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ j(k kVar, int i6) {
        super(0);
        this.f20888e = i6;
        this.f20889h = kVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        Object o0Var;
        int i6 = this.f20888e;
        k kVar = this.f20889h;
        switch (i6) {
            case 0:
                Context context = kVar.f20890e.getContext();
                gi.k.l(context, "rv.context");
                return ((RecentStylerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), RecentStylerEntryPoint.class)).getRecentStyler();
            default:
                f.o oVar = new f.o(kVar.D, kVar);
                RecyclerView recyclerView = kVar.f20890e;
                gi.k.m(recyclerView, "rv");
                m mVar = kVar.f20891h;
                gi.k.m(mVar, "touchController");
                int i10 = oVar.f10081e;
                if (i10 == 0) {
                    o0Var = new o0(mVar, oVar, recyclerView);
                } else if (i10 == 1) {
                    o0Var = new p0(oVar, mVar);
                } else {
                    if (i10 != 2) {
                        return new q0(mVar);
                    }
                    o0Var = new o0(oVar, mVar, recyclerView);
                }
                return o0Var;
        }
    }
}
