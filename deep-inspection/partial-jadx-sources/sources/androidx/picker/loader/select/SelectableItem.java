package androidx.picker.loader.select;

import androidx.picker.features.observable.ObservableProperty;
import androidx.picker.features.observable.b;
import gi.k;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.DisposableHandle;
import um.c;

/* JADX INFO: loaded from: classes.dex */
public class SelectableItem extends ObservableProperty<Boolean> {
    public /* synthetic */ SelectableItem(b bVar, c cVar, int i6, f fVar) {
        this(bVar, (i6 & 2) != 0 ? null : cVar);
    }

    public final boolean isSelected() {
        return getState().booleanValue();
    }

    public final DisposableHandle registerAfterChangeUpdateListener(c cVar) {
        k.m(cVar, "onValueUpdateListener");
        return super.registerAfterChangeUpdateListener(new m2.f(0, cVar));
    }

    public final DisposableHandle registerBeforeChangeUpdateListener(c cVar) {
        k.m(cVar, "onValueUpdateListener");
        return super.registerBeforeChangeUpdateListener(new m2.f(1, cVar));
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public SelectableItem(b bVar, c cVar) {
        super(bVar, cVar);
        k.m(bVar, "mutableState");
    }
}
