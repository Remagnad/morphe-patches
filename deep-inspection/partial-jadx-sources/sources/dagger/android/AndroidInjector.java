package dagger.android;

import dagger.BindsInstance;

/* JADX INFO: loaded from: classes2.dex */
public interface AndroidInjector<T> {

    @Deprecated
    public static abstract class Builder<T> implements Factory<T> {
        public abstract AndroidInjector<T> build();

        @Override // dagger.android.AndroidInjector.Factory
        public final AndroidInjector<T> create(T t10) {
            seedInstance(t10);
            return build();
        }

        @BindsInstance
        public abstract void seedInstance(T t10);
    }

    public interface Factory<T> {
        AndroidInjector<T> create(@BindsInstance T t10);
    }

    void inject(T t10);
}
