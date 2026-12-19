package se;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.RectF;
import android.view.View;
import androidx.databinding.ViewDataBinding;
import androidx.recyclerview.widget.t2;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public abstract class r extends t2 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final mm.j f22526e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final mm.j f22527h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Resources f22528i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final re.a f22529j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final mm.j f22530k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final oc.a f22531l;

    public r(ViewDataBinding viewDataBinding) {
        super(viewDataBinding.getRoot());
        this.f22526e = gi.k.G(new q(viewDataBinding, 1));
        this.f22527h = gi.k.G(new q(viewDataBinding, 2));
        Resources resources = viewDataBinding.getRoot().getResources();
        gi.k.l(resources, "viewDataBinding.root.resources");
        this.f22528i = resources;
        Context context = viewDataBinding.getRoot().getContext();
        gi.k.l(context, "viewDataBinding.root.context");
        this.f22529j = new re.a(context);
        this.f22530k = gi.k.G(new q(viewDataBinding, 0));
        this.f22531l = new oc.a();
    }

    public abstract void q(float f10);

    public abstract void r(ee.b bVar, int i6);

    public re.a s() {
        return this.f22529j;
    }

    public float t() {
        re.a aVarS = s();
        View view = this.itemView;
        gi.k.l(view, "itemView");
        aVarS.getClass();
        return aVarS.a(view, 0.0f);
    }

    public final RecentStyler u() {
        return (RecentStyler) this.f22526e.getValue();
    }

    public final boolean v() {
        MutableStateFlow state = HoneySharedDataKt.getState((HoneySharedData) this.f22530k.getValue(), "IsNewDex");
        return state != null && ((Boolean) state.getValue()).booleanValue();
    }

    public boolean w() {
        return false;
    }

    public void x() {
    }

    public abstract void y(int i6, int i10, int i11, int i12, int i13, RectF rectF);

    public abstract void z();
}
