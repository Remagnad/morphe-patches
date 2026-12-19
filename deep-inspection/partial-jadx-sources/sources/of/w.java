package of;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PointF;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.transition.utils.DrawableExKt;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostView;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;

/* JADX INFO: loaded from: classes2.dex */
public final class w implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f19319e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Bitmap f19320h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final PointF f19321i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final PointF f19322j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final PointF f19323k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final p0 f19324l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Paint f19325m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final v f19326n;

    public w(View view, WorkspaceCellLayout workspaceCellLayout, View view2, PointF pointF, p0 p0Var) {
        Path outlinePath;
        Bitmap bitmap;
        gi.k.m(workspaceCellLayout, "cellLayout");
        gi.k.m(view2, "targetView");
        this.f19319e = "PendingWidgetDropAnimationHelper";
        this.f19325m = new Paint();
        this.f19326n = new v();
        Bitmap bitmapCreateBitmap = (!(view instanceof ImageView) || (bitmap = DrawableExKt.getBitmap(((ImageView) view).getDrawable())) == null) ? null : Bitmap.createBitmap(bitmap);
        if (bitmapCreateBitmap == null) {
            bitmapCreateBitmap = Bitmap.createBitmap(view.getMeasuredWidth(), view.getMeasuredHeight(), Bitmap.Config.ARGB_8888);
            Canvas canvas = new Canvas(bitmapCreateBitmap);
            if ((view instanceof HoneyAppWidgetHostView) && (outlinePath = ((HoneyAppWidgetHostView) view).getOutlinePath()) != null) {
                canvas.clipPath(outlinePath);
            }
            view.draw(canvas);
        }
        Bitmap bitmapCreateScaledBitmap = bitmapCreateBitmap != null ? Bitmap.createScaledBitmap(bitmapCreateBitmap, (int) (view.getScaleX() * view.getMeasuredWidth()), (int) (view.getScaleY() * view.getMeasuredHeight()), false) : null;
        if (bitmapCreateBitmap != null) {
            bitmapCreateBitmap.recycle();
        }
        if (bitmapCreateScaledBitmap == null) {
            throw new IllegalStateException("originalBitmap is null".toString());
        }
        this.f19320h = bitmapCreateScaledBitmap;
        ViewGroup.LayoutParams layoutParams = view2.getLayoutParams();
        gi.k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
        CellLayout.LayoutParams layoutParams2 = (CellLayout.LayoutParams) layoutParams;
        int cellWidth = workspaceCellLayout.getCellWidth();
        int cellHeight = workspaceCellLayout.getCellHeight();
        float cellHSpan = layoutParams2.getCellHSpan() * cellWidth;
        float cellVSpan = layoutParams2.getCellVSpan() * cellHeight;
        PointF pointF2 = new PointF((cellHSpan / 2.0f) + (layoutParams2.getCellX() * cellWidth), (cellVSpan / 2.0f) + (layoutParams2.getCellY() * cellHeight));
        if (workspaceCellLayout.isRtl()) {
            pointF2.x = ((layoutParams2.getCellHSpan() * cellWidth) / 2.0f) + (((workspaceCellLayout.getCellX() - layoutParams2.getCellX()) - layoutParams2.getCellHSpan()) * cellWidth);
        }
        this.f19321i = new PointF(pointF.x - (bitmapCreateScaledBitmap.getWidth() / 2.0f), pointF.y - (bitmapCreateScaledBitmap.getHeight() / 2.0f));
        this.f19322j = new PointF(pointF.x - pointF2.x, pointF.y - pointF2.y);
        this.f19323k = new PointF(cellHSpan / bitmapCreateScaledBitmap.getWidth(), cellVSpan / bitmapCreateScaledBitmap.getHeight());
        this.f19324l = p0Var;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f19319e;
    }
}
