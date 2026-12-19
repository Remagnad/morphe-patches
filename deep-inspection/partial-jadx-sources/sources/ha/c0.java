package ha;

import com.honeyspace.common.ui.window.WindowBounds;

/* JADX INFO: loaded from: classes2.dex */
public final class c0 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f12934e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WindowBounds f12935h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ c0(WindowBounds windowBounds, int i6) {
        super(0);
        this.f12934e = i6;
        this.f12935h = windowBounds;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        int i6 = this.f12934e;
        WindowBounds windowBounds = this.f12935h;
        switch (i6) {
            case 0:
                return Integer.valueOf(windowBounds.getInsets().left);
            case 1:
                return Integer.valueOf(windowBounds.getInsets().right);
            case 2:
                return Integer.valueOf(windowBounds.getInsets().left);
            case 3:
                return Integer.valueOf(windowBounds.getInsets().right);
            case 4:
                return Integer.valueOf(windowBounds.getInsets().bottom);
            case 5:
                return Integer.valueOf(windowBounds.getInsets().left + windowBounds.getCutout().left);
            case 6:
                return Integer.valueOf(windowBounds.getInsets().right + windowBounds.getCutout().right);
            case 7:
                return Integer.valueOf(windowBounds.getInsets().left);
            case 8:
                return Integer.valueOf(windowBounds.getInsets().right);
            case 9:
                return Integer.valueOf(windowBounds.getInsets().left + windowBounds.getCutout().left);
            case 10:
                return Integer.valueOf(!windowBounds.isLandscape() ? 1 : 0);
            case 11:
                return Integer.valueOf(windowBounds.getInsets().right + windowBounds.getCutout().right);
            case 12:
                return Integer.valueOf(windowBounds.getInsets().left);
            default:
                return Integer.valueOf(windowBounds.getInsets().right);
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        switch (this.f12934e) {
            case 0:
                break;
            case 1:
                break;
            case 2:
                break;
            case 3:
                break;
            case 4:
                break;
            case 5:
                break;
            case 6:
                break;
            case 7:
                break;
            case 8:
                break;
            case 9:
                break;
            case 10:
                break;
            case 11:
                break;
            case 12:
                break;
            default:
                break;
        }
        return mo181invoke();
    }
}
