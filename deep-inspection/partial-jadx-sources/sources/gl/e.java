package gl;

import com.honeyspace.sdk.HoneySpaceManager;
import com.honeyspace.ui.common.drag.ClipDataHelper;
import com.honeyspace.ui.common.drag.PinItemRequestHolder;
import com.honeyspace.ui.common.widget.WidgetSizeUtil;
import com.sec.android.app.launcher.AddItemActivity;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f12278e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AddItemActivity f12279h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ e(AddItemActivity addItemActivity, int i6) {
        super(0);
        this.f12278e = i6;
        this.f12279h = addItemActivity;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f12278e;
        AddItemActivity addItemActivity = this.f12279h;
        switch (i6) {
            case 0:
                return (ClipDataHelper) ((q) AddItemActivity.j(addItemActivity)).f12363g1.get();
            case 1:
                return ((q) AddItemActivity.j(addItemActivity)).getCommonSettingsDataSource();
            case 2:
                return ((q) AddItemActivity.j(addItemActivity)).getCoverSyncHelper();
            case 3:
                return ((q) AddItemActivity.j(addItemActivity)).getHoneyAppWidgetHostHolder().getCurrentHost();
            case 4:
                return ((q) AddItemActivity.j(addItemActivity)).getHoneyDataSource();
            case 5:
                return ((q) AddItemActivity.j(addItemActivity)).getHoneyScreenManager();
            case 6:
                return ((HoneySpaceManager) ((q) AddItemActivity.j(addItemActivity)).f12438w1.get()).getHoneySharedData();
            case 7:
                return (PinItemRequestHolder) ((q) AddItemActivity.j(addItemActivity)).f12358f1.get();
            case 8:
                return ((q) AddItemActivity.j(addItemActivity)).f12349d;
            default:
                return (WidgetSizeUtil) ((q) AddItemActivity.j(addItemActivity)).M1.get();
        }
    }
}
