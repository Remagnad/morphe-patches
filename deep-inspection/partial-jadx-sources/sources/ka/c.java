package ka;

import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import dagger.hilt.EntryPoints;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f16236e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ q f16237h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ c(q qVar, int i6) {
        super(0);
        this.f16236e = i6;
        this.f16237h = qVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f16236e;
        q qVar = this.f16237h;
        switch (i6) {
            case 0:
                View rootView = qVar.f16330i.getRootView();
                ViewParent parent = rootView != null ? rootView.getParent() : null;
                ViewGroup viewGroup = parent instanceof ViewGroup ? (ViewGroup) parent : null;
                View childAt = viewGroup != null ? viewGroup.getChildAt(1) : null;
                if (childAt != null) {
                    childAt.requestFocus();
                }
                return mm.n.f17980a;
            case 1:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(qVar.f16328e), SingletonEntryPoint.class)).getCommonSettingsDataSource();
            case 2:
                switch (i6) {
                    case 2:
                        return qVar.f16329h.f6667l1;
                    default:
                        return qVar.f16329h.f6667l1;
                }
            case 3:
                switch (i6) {
                    case 2:
                        return qVar.f16329h.f6667l1;
                    default:
                        return qVar.f16329h.f6667l1;
                }
            default:
                return ((gl.t) ((d0) EntryPoints.get(ContextExtensionKt.getHomeAppContext(qVar.f16328e), d0.class))).getDisableCandidateAppCache();
        }
    }
}
