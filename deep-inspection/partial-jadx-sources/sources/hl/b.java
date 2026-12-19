package hl;

import com.honeyspace.sdk.HoneySpaceManager;
import com.sec.android.app.launcher.apppicker.AppPickerActivity;
import gl.q;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f13931e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppPickerActivity f13932h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ b(AppPickerActivity appPickerActivity, int i6) {
        super(0);
        this.f13931e = i6;
        this.f13932h = appPickerActivity;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f13931e;
        AppPickerActivity appPickerActivity = this.f13932h;
        switch (i6) {
            case 0:
                return ((q) ((g) appPickerActivity.f8135l.getValue())).getHoneyScreenManager();
            default:
                return ((HoneySpaceManager) ((q) ((g) appPickerActivity.f8135l.getValue())).f12438w1.get()).getHoneySharedData();
        }
    }
}
