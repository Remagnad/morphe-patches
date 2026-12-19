package z4;

import android.content.Context;
import android.graphics.Point;
import android.view.Display;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import cn.j;
import com.android.systemui.shared.controls.ControlsProviderServiceWrapper;
import com.honeyspace.common.Rune;
import com.honeyspace.sdk.IconStyleCreator;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.databinding.MultiSelectPanelBinding;
import com.sec.android.app.launcher.R;
import eb.m2;
import eb.r2;
import gi.k;
import java.util.Spliterators;
import java.util.function.Supplier;
import p8.w;
import xd.d;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements Supplier {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f26209e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f26210h;

    public /* synthetic */ a(int i6, Object obj) {
        this.f26209e = i6;
        this.f26210h = obj;
    }

    @Override // java.util.function.Supplier
    public final Object get() {
        MultiSelectPanelBinding multiSelectPanelBinding;
        Display display;
        int i6 = this.f26209e;
        Object obj = this.f26210h;
        switch (i6) {
            case 0:
                return ControlsProviderServiceWrapper.lambda$setControlsProviderInfoBuilderSupplier$0((Supplier) obj);
            case 1:
                w wVar = (w) obj;
                k.m(wVar, "this$0");
                Point point = new Point(wVar.c().getWorkspaceCellX().getValue().intValue(), wVar.c().getWorkspaceCellY().getValue().intValue());
                IconStyleCreator iconStyleCreator = wVar.f19890k;
                IconStyle verticalIconStyle = iconStyleCreator.getVerticalIconStyle(point);
                IconStyle verticalIconStyle2 = iconStyleCreator.getVerticalIconStyle(new Point(wVar.c().getApplistCellX().getValue().intValue(), wVar.c().getApplistCellY().getValue().intValue()));
                IconStyle horizontalIconStyle = iconStyleCreator.getHorizontalIconStyle(new Point(wVar.c().getWorkspaceCellX().getValue().intValue(), wVar.c().getWorkspaceCellY().getValue().intValue()));
                IconStyle horizontalIconStyle2 = iconStyleCreator.getHorizontalIconStyle(new Point(wVar.c().getApplistCellX().getValue().intValue(), wVar.c().getApplistCellY().getValue().intValue()));
                if (!Rune.Companion.getSUPPORT_TABLET_TYPE()) {
                    int iconSize = verticalIconStyle.getIconSize();
                    int iconSize2 = verticalIconStyle2.getIconSize();
                    if (iconSize < iconSize2) {
                        iconSize = iconSize2;
                    }
                    return Integer.valueOf(iconSize);
                }
                int iconSize3 = verticalIconStyle.getIconSize();
                int iconSize4 = horizontalIconStyle.getIconSize();
                if (iconSize3 < iconSize4) {
                    iconSize3 = iconSize4;
                }
                int iconSize5 = verticalIconStyle2.getIconSize();
                int iconSize6 = horizontalIconStyle2.getIconSize();
                if (iconSize5 < iconSize6) {
                    iconSize5 = iconSize6;
                }
                if (iconSize3 < iconSize5) {
                    iconSize3 = iconSize5;
                }
                return Integer.valueOf(iconSize3);
            case 2:
                m2 m2Var = (m2) obj;
                k.m(m2Var, "this$0");
                return m2Var.f9468q;
            case 3:
                r2 r2Var = (r2) obj;
                k.m(r2Var, "this$0");
                FrameLayout frameLayout = (FrameLayout) r2Var.f9546h.getRoot().getView().findViewById(R.id.multi_select_panel);
                if (frameLayout == null || (multiSelectPanelBinding = (MultiSelectPanelBinding) DataBindingUtil.getBinding(frameLayout)) == null) {
                    return null;
                }
                return multiSelectPanelBinding.getVm();
            case 4:
                d dVar = (d) obj;
                k.m(dVar, "this$0");
                Context context = dVar.f25448e;
                if (context == null || (display = context.getDisplay()) == null) {
                    return null;
                }
                return Integer.valueOf(display.getRotation());
            default:
                j jVar = (j) obj;
                k.m(jVar, "$this_asStream");
                return Spliterators.spliteratorUnknownSize(jVar.iterator(), 16);
        }
    }
}
