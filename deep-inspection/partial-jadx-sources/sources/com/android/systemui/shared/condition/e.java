package com.android.systemui.shared.condition;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class e implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f4880e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f4881h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f4882i;

    public /* synthetic */ e(int i6, Object obj, Object obj2) {
        this.f4880e = i6;
        this.f4881h = obj;
        this.f4882i = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f4880e;
        Object obj = this.f4882i;
        Object obj2 = this.f4881h;
        switch (i6) {
            case 0:
                ((Monitor.AnonymousClass1) obj2).lambda$onConditionChanged$0((Condition) obj);
                break;
            default:
                ((Monitor) obj2).lambda$removeSubscription$4((Monitor.Subscription.Token) obj);
                break;
        }
    }
}
