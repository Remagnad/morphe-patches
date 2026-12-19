package androidx.lifecycle.viewmodel;

import androidx.lifecycle.ViewModel;
import gi.k;
import um.c;

/* JADX INFO: loaded from: classes.dex */
public final class ViewModelInitializer<T extends ViewModel> {
    private final Class<T> clazz;
    private final c initializer;

    public ViewModelInitializer(Class<T> cls, c cVar) {
        k.m(cls, "clazz");
        k.m(cVar, "initializer");
        this.clazz = cls;
        this.initializer = cVar;
    }

    public final Class<T> getClazz$lifecycle_viewmodel_release() {
        return this.clazz;
    }

    public final c getInitializer$lifecycle_viewmodel_release() {
        return this.initializer;
    }
}
