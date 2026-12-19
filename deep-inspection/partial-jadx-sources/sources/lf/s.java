package lf;

import android.content.Context;
import android.graphics.Point;
import com.honeyspace.common.di.HoneySpaceType;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.iconview.style.DexIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.FlipIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.FoldCoverMainSyncIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.FoldFrontIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.FoldMainIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.PhoneIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.TabletIconStyleFactory;
import com.honeyspace.ui.common.util.TaskbarUtil;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class s implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f17043e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneySpaceType f17044h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CoverSyncHelper f17045i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f17046j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final mm.j f17047k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Point f17048l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final r f17049m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final MutableStateFlow f17050n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final StateFlow f17051o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public IconStyle f17052p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public Integer f17053q;

    public s(Context context, HoneySpaceType honeySpaceType, int i6, int i10, CoverSyncHelper coverSyncHelper, boolean z2, TaskbarUtil taskbarUtil) {
        r kVar;
        gi.k.m(context, "context");
        gi.k.m(honeySpaceType, "spaceType");
        gi.k.m(coverSyncHelper, "coverSyncHelper");
        gi.k.m(taskbarUtil, "taskbarUtil");
        this.f17043e = context;
        this.f17044h = honeySpaceType;
        this.f17045i = coverSyncHelper;
        this.f17046j = "WorkspaceLayoutStyle";
        this.f17047k = gi.k.G(new gf.a(4, this));
        this.f17048l = new Point(i6, i10);
        if (honeySpaceType == HoneySpaceType.DEX_SPACE) {
            kVar = new c(context, c());
        } else {
            ModelFeature.Companion companion = ModelFeature.Companion;
            kVar = companion.isFoldModel() ? (coverSyncHelper.isCoverMainSyncEnabled() && ContextExtensionKt.isMainDisplay(context)) ? new k(context, c()) : ContextExtensionKt.isMainDisplay(context) ? new h(context, c()) : new f(context, c()) : companion.isTabletModel() ? z2 ? new u(context, c(), taskbarUtil) : new z(context, c()) : new w(context, c());
        }
        this.f17049m = kVar;
        MutableStateFlow MutableStateFlow = StateFlowKt.MutableStateFlow(a());
        this.f17050n = MutableStateFlow;
        this.f17051o = FlowKt.asStateFlow(MutableStateFlow);
        this.f17052p = b();
    }

    public final b a() {
        ModelFeature.Companion companion = ModelFeature.Companion;
        boolean zIsFoldModel = companion.isFoldModel();
        Context context = this.f17043e;
        if (!zIsFoldModel) {
            return companion.isTabletModel() ? new v(context, c(), this.f17048l, 1) : new v(context, c(), this.f17048l, 0);
        }
        if (this.f17045i.isCoverMainSyncEnabled() && ContextExtensionKt.isMainDisplay(context)) {
            return new i(context, c(), this.f17048l);
        }
        return ContextExtensionKt.isMainDisplay(context) ? new d(context, c(), this.f17048l, 1) : new d(context, c(), this.f17048l, 0);
    }

    public final IconStyle b() {
        IconStyle iconStyle;
        HoneySpaceType honeySpaceType = this.f17044h;
        HoneySpaceType honeySpaceType2 = HoneySpaceType.DEX_SPACE;
        Context context = this.f17043e;
        if (honeySpaceType == honeySpaceType2) {
            iconStyle = new DexIconStyleFactory(context).getIconStyle(this.f17048l, 0);
        } else {
            ModelFeature.Companion companion = ModelFeature.Companion;
            if (companion.isTabletModel()) {
                iconStyle = new TabletIconStyleFactory(context).getIconStyle(this.f17048l, 0);
            } else if (companion.isFlipModel()) {
                iconStyle = new FlipIconStyleFactory(context).getIconStyle(this.f17048l, 0);
            } else if (!companion.isFoldModel()) {
                iconStyle = new PhoneIconStyleFactory(context).getIconStyle(this.f17048l, 0);
            } else if (this.f17045i.isCoverMainSyncEnabled() && ContextExtensionKt.isMainDisplay(context)) {
                FoldCoverMainSyncIconStyleFactory foldCoverMainSyncIconStyleFactory = new FoldCoverMainSyncIconStyleFactory(context);
                Point point = this.f17048l;
                iconStyle = foldCoverMainSyncIconStyleFactory.getIconStyle(new Point(point.x * 2, point.y), 0);
            } else {
                iconStyle = ContextExtensionKt.isMainDisplay(context) ? new FoldMainIconStyleFactory(context).getIconStyle(this.f17048l, 0) : new FoldFrontIconStyleFactory(context).getIconStyle(this.f17048l, 0);
            }
        }
        r rVar = this.f17049m;
        int iL = rVar.l();
        StateFlow stateFlow = this.f17051o;
        iconStyle.setIconPadding(new Point(((b) stateFlow.getValue()).a() + iL, ((b) stateFlow.getValue()).b() + rVar.m()));
        iconStyle.setApplyThemeLabel(true);
        this.f17053q = Integer.valueOf(iconStyle.getIconSize());
        LogTagBuildersKt.info(this, "iconSize: " + iconStyle.getIconSize());
        return iconStyle;
    }

    public final WindowBounds c() {
        return (WindowBounds) this.f17047k.getValue();
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f17046j;
    }
}
