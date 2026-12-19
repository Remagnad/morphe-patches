package t1;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.picker.features.composable.ComposableStrategy;
import androidx.recyclerview.widget.t2;
import com.sec.android.app.launcher.R;
import gi.k;
import java.util.LinkedHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class i extends c {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final fe.g f22718q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int f22719r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final an.c f22720s;

    public i(Context context, ComposableStrategy composableStrategy) {
        super(context);
        fe.g gVar = new fe.g(composableStrategy);
        this.f22718q = gVar;
        Object obj = gVar.f11187j;
        this.f22720s = (an.c) obj;
        this.f22719r = ((an.c) obj).f534h + 1;
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemViewType(int i6) {
        Integer numValueOf;
        int iIntValue;
        p2.h hVar = (p2.h) this.f22700h.get(i6);
        fe.g gVar = this.f22718q;
        gVar.getClass();
        k.m(hVar, "viewData");
        e2.g gVarSelectComposableType = ((ComposableStrategy) gVar.f11185h).selectComposableType(hVar);
        if (gVarSelectComposableType != null) {
            e2.c cVar = (e2.c) gVar.f11186i;
            cVar.getClass();
            LinkedHashMap linkedHashMap = cVar.f9190d;
            Integer num = (Integer) linkedHashMap.get(gVarSelectComposableType);
            if (num != null) {
                iIntValue = num.intValue();
            } else {
                int i10 = 0;
                for (mm.f fVar : uh.a.P(new mm.f(gVarSelectComposableType.a(), 0), new mm.f(gVarSelectComposableType.c(), 1), new mm.f(gVarSelectComposableType.d(), 2), new mm.f(gVarSelectComposableType.b(), 3))) {
                    e2.e eVar = (e2.e) fVar.f17966e;
                    int iIntValue2 = ((Number) fVar.f17967h).intValue();
                    if (eVar != null) {
                        int iIndexOf = cVar.f9188b[iIntValue2].indexOf(eVar) + 1;
                        i10 |= iIndexOf == 0 ? 0 : iIndexOf << cVar.f9191e[iIntValue2].f533e;
                    }
                }
                linkedHashMap.put(gVarSelectComposableType, Integer.valueOf(i10));
                iIntValue = i10;
            }
            numValueOf = Integer.valueOf(iIntValue);
        } else {
            numValueOf = null;
        }
        if (numValueOf != null) {
            return numValueOf.intValue();
        }
        if (hVar instanceof p2.f) {
            return this.f22719r;
        }
        throw new RuntimeException("Not Implemented");
    }

    @Override // androidx.recyclerview.widget.k1
    public final t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        e2.d dVar;
        if (!this.f22720s.v(i6)) {
            if (i6 == this.f22719r) {
                return new v1.k(c.c(viewGroup, R.layout.picker_app_text));
            }
            throw new RuntimeException("Not Implemented");
        }
        fe.g gVar = this.f22718q;
        gVar.getClass();
        k.m(viewGroup, "parent");
        View viewInflate = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.picker_app_composable_row_item_view, viewGroup, false);
        e2.g gVarA = gVar.a(i6);
        if (gVarA.a() != null) {
            dVar = e2.d.f9194i;
        } else {
            dVar = gVarA.c() != null ? e2.d.f9193h : e2.d.f9195j;
        }
        k.l(viewInflate, "itemView");
        androidx.compose.ui.platform.e eVar = new androidx.compose.ui.platform.e(7, viewInflate.getContext().getResources());
        viewInflate.setPaddingRelative(((Number) eVar.invoke(Integer.valueOf(dVar.f9197e))).intValue(), ((Number) eVar.invoke((Object) 0)).intValue(), ((Number) eVar.invoke(Integer.valueOf(R.dimen.picker_app_list_padding_end))).intValue(), ((Number) eVar.invoke((Object) 0)).intValue());
        return new v1.b(viewInflate, gVar.a(i6));
    }
}
