package ra;

import android.view.KeyEvent;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21535e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ KeyEvent f21536h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ o(int i6, KeyEvent keyEvent) {
        super(1);
        this.f21535e = i6;
        this.f21536h = keyEvent;
    }

    public final Boolean invoke(int i6) {
        int i10 = this.f21535e;
        KeyEvent keyEvent = this.f21536h;
        switch (i10) {
            case 0:
                return Boolean.valueOf(keyEvent.hasModifiers(i6));
            default:
                if (keyEvent != null) {
                    return Boolean.valueOf(keyEvent.hasModifiers(i6));
                }
                return null;
        }
    }

    @Override // um.c
    public final /* bridge */ /* synthetic */ Object invoke(Object obj) {
        switch (this.f21535e) {
            case 0:
                break;
            default:
                break;
        }
        return invoke(((Number) obj).intValue());
    }
}
