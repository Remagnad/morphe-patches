package gl;

import androidx.lifecycle.SavedStateHandle;
import dagger.hilt.android.ViewModelLifecycle;
import dagger.hilt.android.components.ViewModelComponent;
import dagger.hilt.android.internal.builders.ViewModelComponentBuilder;
import dagger.internal.Preconditions;

/* JADX INFO: loaded from: classes2.dex */
public final class v implements ViewModelComponentBuilder {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final t f12551a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final k f12552b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public SavedStateHandle f12553c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ViewModelLifecycle f12554d;

    public v(t tVar, k kVar) {
        this.f12551a = tVar;
        this.f12552b = kVar;
    }

    @Override // dagger.hilt.android.internal.builders.ViewModelComponentBuilder
    public final ViewModelComponent build() {
        Preconditions.checkBuilderRequirement(this.f12553c, SavedStateHandle.class);
        Preconditions.checkBuilderRequirement(this.f12554d, ViewModelLifecycle.class);
        return new w(this.f12551a, this.f12552b);
    }

    @Override // dagger.hilt.android.internal.builders.ViewModelComponentBuilder
    public final ViewModelComponentBuilder savedStateHandle(SavedStateHandle savedStateHandle) {
        this.f12553c = (SavedStateHandle) Preconditions.checkNotNull(savedStateHandle);
        return this;
    }

    @Override // dagger.hilt.android.internal.builders.ViewModelComponentBuilder
    public final ViewModelComponentBuilder viewModelLifecycle(ViewModelLifecycle viewModelLifecycle) {
        this.f12554d = (ViewModelLifecycle) Preconditions.checkNotNull(viewModelLifecycle);
        return this;
    }
}
