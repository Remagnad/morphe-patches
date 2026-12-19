package fc;

import com.honeyspace.common.ui.window.WindowBounds;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f10990e = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ l f10991h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ WindowBounds f10992i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(WindowBounds windowBounds, l lVar) {
        super(0);
        this.f10992i = windowBounds;
        this.f10991h = lVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        int i6 = this.f10990e;
        l lVar = this.f10991h;
        WindowBounds windowBounds = this.f10992i;
        switch (i6) {
            case 0:
                return Integer.valueOf(windowBounds.getHeight() - ((Number) lVar.f11000f.getValue()).intValue());
            default:
                return Integer.valueOf(lVar.h() + windowBounds.getInsets().bottom);
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(l lVar, WindowBounds windowBounds) {
        super(0);
        this.f10991h = lVar;
        this.f10992i = windowBounds;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        switch (this.f10990e) {
            case 0:
                break;
            default:
                break;
        }
        return mo181invoke();
    }
}
