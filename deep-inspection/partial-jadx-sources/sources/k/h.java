package k;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.WindowManager;
import android.widget.AdapterView;
import androidx.appcompat.view.menu.ExpandedMenuView;
import com.honeyspace.transition.data.AppTransitionParams;

/* JADX INFO: loaded from: classes.dex */
public final class h implements z, AdapterView.OnItemClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Context f15905e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public LayoutInflater f15906h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public l f15907i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ExpandedMenuView f15908j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public y f15909k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public g f15910l;

    public h(Context context) {
        this.f15905e = context;
        this.f15906h = LayoutInflater.from(context);
    }

    @Override // k.z
    public final void b(l lVar, boolean z2) {
        y yVar = this.f15909k;
        if (yVar != null) {
            yVar.b(lVar, z2);
        }
    }

    @Override // k.z
    public final boolean c(n nVar) {
        return false;
    }

    @Override // k.z
    public final boolean d(f0 f0Var) {
        if (!f0Var.hasVisibleItems()) {
            return false;
        }
        m mVar = new m(f0Var);
        Context context = f0Var.f15920a;
        f.o oVar = new f.o(context);
        h hVar = new h(((f.k) oVar.f10082h).f9988a);
        mVar.f15945i = hVar;
        hVar.f15909k = mVar;
        f0Var.b(hVar, context);
        h hVar2 = mVar.f15945i;
        if (hVar2.f15910l == null) {
            hVar2.f15910l = new g(hVar2);
        }
        g gVar = hVar2.f15910l;
        Object obj = oVar.f10082h;
        f.k kVar = (f.k) obj;
        kVar.f10000m = gVar;
        kVar.f10001n = mVar;
        View view = f0Var.f15934o;
        if (view != null) {
            kVar.f9992e = view;
        } else {
            ((f.k) obj).f9990c = f0Var.f15933n;
            ((f.k) obj).f9991d = f0Var.f15932m;
        }
        ((f.k) obj).f9998k = mVar;
        f.p pVarB = oVar.b();
        mVar.f15944h = pVarB;
        pVarB.setOnDismissListener(mVar);
        WindowManager.LayoutParams attributes = mVar.f15944h.getWindow().getAttributes();
        attributes.type = 1003;
        attributes.flags |= AppTransitionParams.TransitionParams.FLAG_WIDGET_BACKGROUND;
        mVar.f15944h.show();
        y yVar = this.f15909k;
        if (yVar == null) {
            return true;
        }
        yVar.g(f0Var);
        return true;
    }

    @Override // k.z
    public final boolean e(n nVar) {
        return false;
    }

    @Override // k.z
    public final boolean f() {
        return false;
    }

    @Override // k.z
    public final void g() {
        g gVar = this.f15910l;
        if (gVar != null) {
            gVar.notifyDataSetChanged();
        }
    }

    @Override // k.z
    public final void i(Context context, l lVar) {
        if (this.f15905e != null) {
            this.f15905e = context;
            if (this.f15906h == null) {
                this.f15906h = LayoutInflater.from(context);
            }
        }
        this.f15907i = lVar;
        g gVar = this.f15910l;
        if (gVar != null) {
            gVar.notifyDataSetChanged();
        }
    }

    @Override // android.widget.AdapterView.OnItemClickListener
    public final void onItemClick(AdapterView adapterView, View view, int i6, long j10) {
        this.f15907i.q(this.f15910l.getItem(i6), this, 0);
    }
}
