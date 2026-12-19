package e2;

import androidx.picker.features.composable.ComposableStrategy;
import gi.k;
import java.util.List;
import nm.j;

/* JADX INFO: loaded from: classes.dex */
public class i implements ComposableStrategy {
    private final List<e> leftFrameList = j.m1(h2.b.values());
    private final List<e> iconFrameList = j.m1(g2.a.values());
    private final List<e> titleFrameList = j.m1(androidx.picker.features.composable.title.a.values());
    private final List<e> widgetFrameList = j.m1(androidx.picker.features.composable.widget.d.values());

    @Override // androidx.picker.features.composable.ComposableStrategy
    public List<e> getIconFrameList() {
        return this.iconFrameList;
    }

    @Override // androidx.picker.features.composable.ComposableStrategy
    public List<e> getLeftFrameList() {
        return this.leftFrameList;
    }

    @Override // androidx.picker.features.composable.ComposableStrategy
    public List<e> getTitleFrameList() {
        return this.titleFrameList;
    }

    @Override // androidx.picker.features.composable.ComposableStrategy
    public List getWidgetFrameList() {
        return this.widgetFrameList;
    }

    @Override // androidx.picker.features.composable.ComposableStrategy
    public g selectComposableType(p2.h hVar) {
        k.m(hVar, "viewData");
        if (hVar instanceof p2.a) {
            return h.f9204l;
        }
        if (hVar instanceof p2.e) {
            return h.f9207o;
        }
        if (!(hVar instanceof p2.c)) {
            return null;
        }
        p2.c cVar = (p2.c) hVar;
        int iD = cVar.d();
        if (iD == 2) {
            return cVar.e() != null ? h.f9206n : h.f9205m;
        }
        if (iD != 4) {
            return iD != 5 ? h.f9202j : h.f9203k;
        }
        return cVar.e() != null ? h.f9209q : h.f9208p;
    }
}
