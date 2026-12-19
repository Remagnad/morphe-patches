package of;

import com.honeyspace.ui.common.entity.HoneyPot;

/* JADX INFO: loaded from: classes2.dex */
public final class t4 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ HoneyPot f19278e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t4(HoneyPot honeyPot) {
        super(0);
        this.f19278e = honeyPot;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        return this.f19278e.getViewModelFactory();
    }
}
