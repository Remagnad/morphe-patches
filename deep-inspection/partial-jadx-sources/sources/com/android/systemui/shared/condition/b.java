package com.android.systemui.shared.condition;

import java.util.function.Consumer;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b implements Consumer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f4871a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Monitor f4872b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Monitor.Subscription.Token f4873c;

    public /* synthetic */ b(Monitor monitor, Monitor.Subscription.Token token, int i6) {
        this.f4871a = i6;
        this.f4872b = monitor;
        this.f4873c = token;
    }

    @Override // java.util.function.Consumer
    public final void accept(Object obj) {
        int i6 = this.f4871a;
        Monitor monitor = this.f4872b;
        Monitor.Subscription.Token token = this.f4873c;
        switch (i6) {
            case 0:
                monitor.lambda$removeSubscription$3(token, (Condition) obj);
                break;
            default:
                monitor.lambda$addSubscription$1(token, (Condition) obj);
                break;
        }
    }
}
