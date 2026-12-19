package hc;

import android.content.Context;
import android.graphics.Rect;
import android.view.SemBlurInfo;
import android.view.View;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneyActionController;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.sec.android.app.launcher.R;
import java.util.List;
import java.util.WeakHashMap;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class m2 extends HoneyPot {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneySharedData f13400e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneyActionController f13401h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final cc.f f13402i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final cc.c f13403j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f13404k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public View f13405l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Rect f13406m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Rect f13407n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public ec.i f13408o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final Object f13409p;

    @Inject
    public HoneyScreenManager screenManager;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    @Inject
    public m2(Context context, HoneySharedData honeySharedData, HoneyActionController honeyActionController, cc.f fVar, cc.c cVar) {
        super(context, null, 2, 0 == true ? 1 : 0);
        gi.k.m(context, "context");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(honeyActionController, "honeyActionController");
        gi.k.m(fVar, "taskUtil");
        gi.k.m(cVar, "previewPresenter");
        this.f13400e = honeySharedData;
        this.f13401h = honeyActionController;
        this.f13402i = fVar;
        this.f13403j = cVar;
        this.f13404k = "PreviewWindowPot";
        this.f13409p = new Object();
    }

    public static final void a(m2 m2Var) {
        m2Var.getClass();
        if (!Rune.Companion.getSUPPORT_REALTIME_BLUR()) {
            ec.i iVar = m2Var.f13408o;
            if (iVar == null) {
                gi.k.Z("binding");
                throw null;
            }
            iVar.f9687e.setBackground(m2Var.getContext().getDrawable(R.drawable.preview_window_panel_bg));
            return;
        }
        SemBlurInfo semBlurInfoBuild = new SemBlurInfo.Builder(0).setRadius(m2Var.getContext().getResources().getInteger(R.integer.panel_window_blur_radius)).setBackgroundColor(n0.g.b(m2Var.getContext(), R.color.preview_window_blur_bg_color)).setBackgroundCornerRadius(m2Var.getContext().getResources().getDimension(R.dimen.preview_window_corner_radius)).build();
        gi.k.l(semBlurInfoBuild, "Builder(SemBlurInfo.BLUR…\n                .build()");
        ec.i iVar2 = m2Var.f13408o;
        if (iVar2 != null) {
            iVar2.f9688h.semSetBlurInfo(semBlurInfoBuild);
        } else {
            gi.k.Z("binding");
            throw null;
        }
    }

    public final boolean b(int i6, int i10) {
        boolean zContains;
        synchronized (this.f13409p) {
            Rect rect = this.f13407n;
            if (rect != null) {
                zContains = rect.contains(i6, i10);
                LogTagBuildersKt.info(this, "[AERO] isInsidePreviewWindow previewWindowRect=" + this.f13407n);
                LogTagBuildersKt.info(this, "[AERO] isInsidePreviewWindow x=" + i6 + ", y=" + i10 + " result=" + zContains);
            } else {
                zContains = false;
            }
        }
        return zContains;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final View createView() {
        IconItem iconItemB;
        Object obj;
        int i6 = 0;
        ViewDataBinding viewDataBindingInflate = DataBindingUtil.inflate(getLayoutInflater(), R.layout.preview_window_pot_main, null, false);
        ec.i iVar = (ec.i) viewDataBindingInflate;
        iVar.setLifecycleOwner(this);
        RecyclerView recyclerView = iVar.f9688h;
        recyclerView.setHasFixedSize(true);
        List<Object> data = getHoneyData().getData();
        if (data != null && (obj = data.get(0)) != null) {
            this.f13405l = (View) obj;
        }
        View view = this.f13405l;
        if (view == null) {
            gi.k.Z("anchorView");
            throw null;
        }
        Object tag = view.getTag();
        if (tag instanceof yc.g) {
            iconItemB = ((yc.g) tag).f26073n;
        } else {
            gi.k.k(tag, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.hotseat.domain.model.HotseatItem");
            iconItemB = ((fc.i) tag).b();
        }
        IconItem iconItem = iconItemB;
        gi.k.k(iconItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
        AppItem appItem = (AppItem) iconItem;
        int size = appItem.getRunningTaskIdList().size() <= 3 ? appItem.getRunningTaskIdList().size() : 3;
        getContext();
        GridLayoutManager gridLayoutManager = new GridLayoutManager(size);
        recyclerView.setLayoutManager(gridLayoutManager);
        gridLayoutManager.R = new j2(appItem.getRunningTaskIdList().size());
        HoneySharedData honeySharedData = this.f13400e;
        HoneyActionController honeyActionController = this.f13401h;
        HoneyScreenManager honeyScreenManager = this.screenManager;
        if (honeyScreenManager == null) {
            gi.k.Z("screenManager");
            throw null;
        }
        recyclerView.setAdapter(new i2(this, iconItem, honeySharedData, honeyActionController, honeyScreenManager, this.f13402i));
        View root = iVar.getRoot();
        gi.k.l(root, "root");
        WeakHashMap weakHashMap = y0.y0.f25901a;
        if (!y0.n0.c(root) || root.isLayoutRequested()) {
            root.addOnLayoutChangeListener(new k2(this, i6));
        } else {
            a(this);
        }
        gi.k.l(viewDataBindingInflate, "inflate<PreviewWindowPot…wBackground() }\n        }");
        ec.i iVar2 = (ec.i) viewDataBindingInflate;
        this.f13408o = iVar2;
        View root2 = iVar2.getRoot();
        gi.k.l(root2, "binding.root");
        return root2;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f13404k;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void onViewCreated() {
        super.onViewCreated();
        int i6 = 2;
        int[] iArr = new int[2];
        View view = this.f13405l;
        if (view == null) {
            gi.k.Z("anchorView");
            throw null;
        }
        view.getLocationOnScreen(iArr);
        int i10 = iArr[0];
        int i11 = 1;
        int i12 = iArr[1];
        View view2 = this.f13405l;
        if (view2 == null) {
            gi.k.Z("anchorView");
            throw null;
        }
        int width = view2.getWidth() + i10;
        int i13 = iArr[1];
        View view3 = this.f13405l;
        if (view3 == null) {
            gi.k.Z("anchorView");
            throw null;
        }
        this.f13406m = new Rect(i10, i12, width, view3.getHeight() + i13);
        ec.i iVar = this.f13408o;
        if (iVar == null) {
            gi.k.Z("binding");
            throw null;
        }
        iVar.getRoot().setOnTouchListener(new androidx.picker.features.composable.widget.b(6, this));
        ec.i iVar2 = this.f13408o;
        if (iVar2 == null) {
            gi.k.Z("binding");
            throw null;
        }
        iVar2.getRoot().setOnHoverListener(new com.android.systemui.shared.rotation.b(i6, this));
        ec.i iVar3 = this.f13408o;
        if (iVar3 != null) {
            iVar3.getRoot().addOnLayoutChangeListener(new k2(this, i11));
        } else {
            gi.k.Z("binding");
            throw null;
        }
    }
}
