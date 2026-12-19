package androidx.lifecycle;

import kotlinx.coroutines.channels.Channel;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements Observer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f2282a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f2283b;

    public /* synthetic */ a(int i6, Object obj) {
        this.f2282a = i6;
        this.f2283b = obj;
    }

    @Override // androidx.lifecycle.Observer
    public final void onChanged(Object obj) {
        int i6 = this.f2282a;
        Object obj2 = this.f2283b;
        switch (i6) {
            case 0:
                ((MediatorLiveData) obj2).setValue(obj);
                break;
            default:
                ((Channel) obj2).mo204trySendJP2dKIU(obj);
                break;
        }
    }
}
