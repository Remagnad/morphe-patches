package androidx.picker.features.composable.custom;

import e2.e;
import e2.g;
import e2.i;
import f2.a;
import gi.k;
import java.util.Iterator;
import java.util.List;
import mm.d;
import p2.c;
import p2.h;

/* JADX INFO: loaded from: classes.dex */
public abstract class CustomStrategy extends i {
    private final d customWidgetList$delegate = k.G(new a(this, 0));
    private final d widgetFrameList$delegate = k.G(new a(this, 1));

    /* JADX INFO: Access modifiers changed from: private */
    public final List<Object> getCustomWidgetList() {
        return (List) this.customWidgetList$delegate.getValue();
    }

    public abstract List<Object> getCustomFrameList();

    @Override // e2.i, androidx.picker.features.composable.ComposableStrategy
    public List<e> getWidgetFrameList() {
        return (List) this.widgetFrameList$delegate.getValue();
    }

    @Override // e2.i, androidx.picker.features.composable.ComposableStrategy
    public g selectComposableType(h hVar) {
        k.m(hVar, "viewData");
        if (!(hVar instanceof c)) {
            return super.selectComposableType(hVar);
        }
        Iterator<T> it = getCustomWidgetList().iterator();
        if (!it.hasNext()) {
            return super.selectComposableType(hVar);
        }
        android.support.v4.media.e.w(it.next());
        throw null;
    }
}
