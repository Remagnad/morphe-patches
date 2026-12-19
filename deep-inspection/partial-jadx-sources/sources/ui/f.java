package ui;

import f3.d0;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends k.d {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f24113d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ f(d0 d0Var, int i6) {
        super(d0Var);
        this.f24113d = i6;
    }

    @Override // k.d
    public final String e() {
        switch (this.f24113d) {
            case 0:
                return "DELETE FROM item";
            case 1:
                return "DELETE FROM item WHERE id == ?";
            default:
                return "DELETE FROM item WHERE container_id == ?";
        }
    }
}
