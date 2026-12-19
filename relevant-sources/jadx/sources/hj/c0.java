package hj;

import android.content.ClipData;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.BitmapDrawable;
import android.os.Handler;
import android.os.Looper;
import android.view.DragEvent;
import android.view.View;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.LongLongClickOperator;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.OpenThemeDataSource;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.iconview.FolderIconSupplier;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.model.FolderStyle;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.common.ui.IconViewContainer;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.presentation.AppsEdgeRecyclerView;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import java.util.ArrayList;
import java.util.concurrent.CancellationException;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes2.dex */
public final class c0 extends LongLongClickOperator implements LogTag {
    public static final /* synthetic */ int B = 0;
    public final Handler A;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f13697e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final AppsEdgeRecyclerView f13698h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final AppsEdgeViewModel f13699i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f13700j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f13701k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f13702l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f13703m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public t f13704n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Job f13705o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f13706p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f13707q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f13708r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f13709s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f13710t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public IconViewContainer f13711u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f13712v;
    public final mm.j w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public AppsEdgeItem f13713x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final ArrayList f13714y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean f13715z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c0(Context context, AppsEdgeRecyclerView appsEdgeRecyclerView, AppsEdgeViewModel appsEdgeViewModel) {
        super(ViewExtensionKt.getViewScope(appsEdgeRecyclerView));
        gi.k.m(context, "context");
        gi.k.m(appsEdgeViewModel, "viewModel");
        this.f13697e = context;
        this.f13698h = appsEdgeRecyclerView;
        this.f13699i = appsEdgeViewModel;
        this.f13700j = "AppsEdge.FavoriteDrag";
        this.f13701k = -1;
        this.f13702l = -1;
        this.f13703m = -1;
        this.f13706p = 2;
        this.f13708r = true;
        this.f13712v = -1;
        this.w = gi.k.G(new a0(this, 1));
        this.f13714y = new ArrayList();
        this.A = new Handler(Looper.getMainLooper());
    }

    public final boolean a() {
        LogTagBuildersKt.info(this, "cancelReorder");
        Job job = this.f13705o;
        if (job == null) {
            return false;
        }
        Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        this.f13705o = null;
        return true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void b(boolean z2) {
        int i6 = this.f13712v;
        if (i6 == -1) {
            return;
        }
        View viewE = this.f13698h.e(i6);
        IconView iconView = viewE instanceof IconView ? (IconView) viewE : null;
        AppsEdgeViewModel appsEdgeViewModel = this.f13699i;
        IconStyle iconStyle = (IconStyle) appsEdgeViewModel.w.getValue();
        int iconSize = iconStyle != null ? iconStyle.getIconSize() : -1;
        FolderStyle folderStyle = appsEdgeViewModel.folderStyle;
        if (folderStyle == null) {
            gi.k.Z("folderStyle");
            throw null;
        }
        if (iconSize != -1 && iconView != null) {
            Resources resources = this.f13697e.getResources();
            FolderIconSupplier.Companion companion = FolderIconSupplier.Companion;
            Context context = this.f13697e;
            iconView.setFolderBackground(new BitmapDrawable(resources, FolderIconSupplier.Companion.createBackgroundBitmap$default(companion, context, iconSize, FolderStyle.getColoredBg$default(folderStyle, context, 0, 2, null), ((OpenThemeDataSource) this.w.getValue()).isDefaultTheme(), folderStyle.getColor(0), false, 32, null)), z2);
        }
        if (z2) {
            return;
        }
        this.f13712v = -1;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0028  */
    public final int c() {
        boolean z2;
        AppsEdgeRecyclerView appsEdgeRecyclerView = this.f13698h;
        int childCount = appsEdgeRecyclerView.getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            View viewE = appsEdgeRecyclerView.e(i6);
            Object tag = viewE != null ? viewE.getTag() : null;
            AppsEdgeItem appsEdgeItem = tag instanceof AppsEdgeItem ? (AppsEdgeItem) tag : null;
            if (appsEdgeItem != null) {
                z2 = appsEdgeItem.isEmpty();
            }
            if (z2) {
                return i6;
            }
        }
        return -1;
    }

    public final void d() {
        this.f13711u = null;
    }

    public final void e() {
        AppsEdgeRecyclerView appsEdgeRecyclerView = this.f13698h;
        int childCount = appsEdgeRecyclerView.getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            View viewE = appsEdgeRecyclerView.e(i6);
            Object tag = viewE != null ? viewE.getTag() : null;
            AppsEdgeItem appsEdgeItem = tag instanceof AppsEdgeItem ? (AppsEdgeItem) tag : null;
            if (appsEdgeItem != null) {
                appsEdgeItem.setPosition(i6);
                appsEdgeItem.setStartPos(i6);
            }
        }
    }

    public final void f() {
        ArrayList arrayList = this.f13714y;
        arrayList.clear();
        AppsEdgeRecyclerView appsEdgeRecyclerView = this.f13698h;
        int childCount = appsEdgeRecyclerView.getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt = appsEdgeRecyclerView.getChildAt(i6);
            arrayList.add(new Rect(childAt.getLeft(), childAt.getTop(), childAt.getRight(), childAt.getBottom()));
        }
    }

    public final boolean g(int i6) {
        View viewE = this.f13698h.e(i6);
        Object tag = viewE != null ? viewE.getTag() : null;
        AppsEdgeItem appsEdgeItem = tag instanceof AppsEdgeItem ? (AppsEdgeItem) tag : null;
        if (appsEdgeItem != null) {
            return appsEdgeItem.isEmpty() || appsEdgeItem.isDummy();
        }
        return false;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f13700j;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final boolean h(View view, DragEvent dragEvent) {
        IconStyle iconStyle = (IconStyle) this.f13699i.w.getValue();
        if (iconStyle == null) {
            return false;
        }
        float iconSize = iconStyle.getIconSize() * 0.75f;
        float f10 = 2;
        float height = ((view.getHeight() - iconSize) / f10) + view.getY();
        float width = ((view.getWidth() - iconSize) / f10) + view.getX();
        return new RectF(width, height, width + iconSize, iconSize + height).contains(dragEvent.getX(), dragEvent.getY());
    }

    public final void i(AppsEdgeItem appsEdgeItem) {
        LogTagBuildersKt.info(this, "setDragItem : item=" + appsEdgeItem);
        this.f13713x = appsEdgeItem;
        this.f13708r = appsEdgeItem.isFavorite();
        this.f13701k = -1;
        this.f13703m = -1;
        this.f13702l = -1;
        e();
        f();
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0050  */
    public final void j(View view, ClipData clipData) {
        boolean z2;
        gi.k.m(view, "view");
        if (this.f13711u != null) {
            LogTagBuildersKt.info(this, "startDrag : dragView is not null");
            return;
        }
        Object tag = view.getTag();
        AppsEdgeItem appsEdgeItem = tag instanceof AppsEdgeItem ? (AppsEdgeItem) tag : null;
        this.f13713x = appsEdgeItem;
        LogTagBuildersKt.info(this, "startDrag : item=" + appsEdgeItem);
        if (view instanceof IconViewContainer) {
            IconViewContainer iconViewContainer = (IconViewContainer) view;
            this.f13711u = iconViewContainer;
            AppsEdgeItem appsEdgeItem2 = this.f13713x;
            int i6 = 0;
            this.f13709s = appsEdgeItem2 != null ? appsEdgeItem2.isAdded() : false;
            AppsEdgeItem appsEdgeItem3 = this.f13713x;
            if (appsEdgeItem3 != null) {
                z2 = appsEdgeItem3.isFavorite();
            }
            setLongLongClickEnable(z2);
            la.k kVar = new la.k(iconViewContainer, this);
            if (((Boolean) this.f13699i.f7781u.getValue()).booleanValue()) {
                AppsEdgeItem appsEdgeItem4 = this.f13713x;
                if (gi.k.d(appsEdgeItem4 != null ? appsEdgeItem4.getType() : null, ItemType.APP.getValue())) {
                    i6 = 256;
                }
            }
            if (iconViewContainer.startDragAndDrop(clipData, kVar, null, i6 | 1049088)) {
                return;
            }
            this.f13711u = null;
        }
    }

    public final void k(int i6, int i10) {
        LogTagBuildersKt.info(this, "startReorder : " + i6 + " -> " + i10);
        if (i6 == i10) {
            return;
        }
        this.f13705o = BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this.f13698h), null, null, new b0(this, i10, i6, null), 3, null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void l(boolean z2) {
        IconView iconView;
        IconView iconView2;
        AppsEdgeViewModel appsEdgeViewModel = this.f13699i;
        Bitmap bitmapCreateScaledBitmap = null;
        if (!z2) {
            AppsEdgeItem appsEdgeItem = this.f13713x;
            if ((appsEdgeItem != null && appsEdgeItem.isFavorite()) != true && !((Boolean) appsEdgeViewModel.f7781u.getValue()).booleanValue()) {
                IconViewContainer iconViewContainer = this.f13711u;
                if (!gi.k.c((iconViewContainer == null || (iconView = iconViewContainer.getIconView()) == null) ? null : Float.valueOf(iconView.getAlpha()), 0.3f)) {
                    IconViewContainer iconViewContainer2 = this.f13711u;
                    IconView iconView3 = iconViewContainer2 != null ? iconViewContainer2.getIconView() : null;
                    if (iconView3 != null) {
                        iconView3.setAlpha(1.0f);
                    }
                }
                this.f13711u = null;
                return;
            }
            if (this.f13715z) {
                this.A.postDelayed(new com.honeyspace.ui.common.widget.a(22, this), 300L);
                return;
            }
            IconViewContainer iconViewContainer3 = this.f13711u;
            if (iconViewContainer3 != null) {
                iconViewContainer3.setWillNotDraw(true);
                Bitmap bitmap = iconViewContainer3.f7738h;
                if (bitmap != null) {
                    bitmap.recycle();
                }
                iconViewContainer3.f7738h = null;
            }
            IconViewContainer iconViewContainer4 = this.f13711u;
            IconView iconView4 = iconViewContainer4 != null ? iconViewContainer4.getIconView() : null;
            if (iconView4 != null) {
                iconView4.setVisibility(0);
            }
            this.f13711u = null;
            return;
        }
        AppsEdgeItem appsEdgeItem2 = this.f13713x;
        if ((appsEdgeItem2 != null && appsEdgeItem2.isFavorite()) != true && !((Boolean) appsEdgeViewModel.f7781u.getValue()).booleanValue()) {
            IconViewContainer iconViewContainer5 = this.f13711u;
            IconView iconView5 = iconViewContainer5 != null ? iconViewContainer5.getIconView() : null;
            if (iconView5 == null) {
                return;
            }
            iconView5.setAlpha(0.4f);
            return;
        }
        IconViewContainer iconViewContainer6 = this.f13711u;
        if (iconViewContainer6 == null || (iconView2 = iconViewContainer6.getIconView()) == null) {
            return;
        }
        Bitmap outlineBitmap = iconView2.getOutlineBitmap(iconView2.getCurrentTextColor());
        if (outlineBitmap != null) {
            bitmapCreateScaledBitmap = Bitmap.createScaledBitmap(outlineBitmap, iconView2.getIconStyle().getIconSize(), iconView2.getIconStyle().getIconSize(), true);
            gi.k.l(bitmapCreateScaledBitmap, "createScaledBitmap(this, width, height, filter)");
        }
        IconViewContainer iconViewContainer7 = this.f13711u;
        if (iconViewContainer7 != null) {
            Point iconCenterPosition = IconView.Companion.getIconCenterPosition(this.f13697e, iconViewContainer7.getWidth(), iconViewContainer7.getHeight(), iconView2.getIconStyle());
            if (bitmapCreateScaledBitmap != null && iconCenterPosition != null) {
                iconViewContainer7.setWillNotDraw(false);
                iconViewContainer7.f7738h = bitmapCreateScaledBitmap;
                int i6 = iconCenterPosition.x;
                Bitmap bitmap2 = iconViewContainer7.f7738h;
                int width = i6 - ((bitmap2 != null ? bitmap2.getWidth() : 0) / 2);
                int i10 = iconCenterPosition.y;
                Bitmap bitmap3 = iconViewContainer7.f7738h;
                int height = i10 - ((bitmap3 != null ? bitmap3.getHeight() : 0) / 2);
                int i11 = iconCenterPosition.x;
                Bitmap bitmap4 = iconViewContainer7.f7738h;
                int width2 = ((bitmap4 != null ? bitmap4.getWidth() : 0) / 2) + i11;
                int i12 = iconCenterPosition.y;
                Bitmap bitmap5 = iconViewContainer7.f7738h;
                iconViewContainer7.f7739i = new Rect(width, height, width2, ((bitmap5 != null ? bitmap5.getHeight() : 0) / 2) + i12);
            }
        }
        iconView2.setVisibility(4);
    }
}
