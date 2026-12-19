package androidx.picker.features.observable;

import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public class UpdateObservableProperty<T, R> extends ObservableProperty<R> {
    private final e mutableState;

    public /* synthetic */ UpdateObservableProperty(e eVar, um.c cVar, int i6, f fVar) {
        this(eVar, (i6 & 2) != 0 ? null : cVar);
    }

    public final void update(T t10) {
        this.mutableState.f2320a = t10;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public UpdateObservableProperty(e eVar, um.c cVar) {
        super(eVar, cVar);
        k.m(eVar, "mutableState");
        this.mutableState = eVar;
    }
}
