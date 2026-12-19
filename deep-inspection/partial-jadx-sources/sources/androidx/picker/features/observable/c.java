package androidx.picker.features.observable;

import kotlinx.coroutines.DisposableHandle;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class c implements DisposableHandle {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2316e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ObservableProperty f2317h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ um.e f2318i;

    public /* synthetic */ c(ObservableProperty observableProperty, um.e eVar, int i6) {
        this.f2316e = i6;
        this.f2317h = observableProperty;
        this.f2318i = eVar;
    }

    @Override // kotlinx.coroutines.DisposableHandle
    public final void dispose() {
        int i6 = this.f2316e;
        um.e eVar = this.f2318i;
        ObservableProperty observableProperty = this.f2317h;
        switch (i6) {
            case 0:
                ObservableProperty.m31registerBeforeChangeUpdateListener$lambda1(observableProperty, eVar);
                break;
            default:
                ObservableProperty.m30registerAfterChangeUpdateListener$lambda2(observableProperty, eVar);
                break;
        }
    }
}
