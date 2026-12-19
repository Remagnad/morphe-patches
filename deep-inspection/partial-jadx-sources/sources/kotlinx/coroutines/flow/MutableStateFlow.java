package kotlinx.coroutines.flow;

/* JADX INFO: loaded from: classes2.dex */
public interface MutableStateFlow<T> extends StateFlow<T>, MutableSharedFlow<T> {
    boolean compareAndSet(T t10, T t11);

    @Override // kotlinx.coroutines.flow.StateFlow
    T getValue();

    void setValue(T t10);
}
