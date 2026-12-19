package hf;

import android.appwidget.AppWidgetProviderInfo;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import com.honeyspace.ui.common.widget.BitmapRenderer;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetExpandViewModel;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class d implements BitmapRenderer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f13633a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f13634b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ WidgetExpandViewModel f13635c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ AppWidgetProviderInfo f13636d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f13637e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ int f13638f;

    public d(int i6, int i10, WidgetExpandViewModel widgetExpandViewModel, AppWidgetProviderInfo appWidgetProviderInfo, int i11, int i12) {
        this.f13633a = i6;
        this.f13634b = i10;
        this.f13635c = widgetExpandViewModel;
        this.f13636d = appWidgetProviderInfo;
        this.f13637e = i11;
        this.f13638f = i12;
    }

    @Override // com.honeyspace.ui.common.widget.BitmapRenderer
    public final void draw(Canvas canvas) {
        AppWidgetProviderInfo appWidgetProviderInfo = this.f13636d;
        int i6 = this.f13633a;
        int i10 = this.f13634b;
        RectF rectF = new RectF(0.0f, 0.0f, i6, i10);
        int i11 = 1;
        Paint paint = new Paint(1);
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(-1);
        WidgetExpandViewModel widgetExpandViewModel = this.f13635c;
        float dimension = widgetExpandViewModel.f7410e.getResources().getDimension(R.dimen.system_app_widget_background_radius);
        if (canvas != null) {
            canvas.drawRoundRect(rectF, dimension, dimension, paint);
        }
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(widgetExpandViewModel.f7410e.getResources().getDimension(R.dimen.widget_preview_divider_width));
        paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
        float f10 = rectF.left;
        float fWidth = rectF.width();
        int i12 = this.f13637e;
        float f11 = fWidth / i12;
        int i13 = 1;
        while (i13 < i12) {
            float f12 = f10 + f11;
            if (canvas != null) {
                canvas.drawLine(f12, 0.0f, f12, i10, paint);
            }
            i13++;
            f10 = f12;
        }
        float f13 = rectF.top;
        float fHeight = rectF.height();
        int i14 = this.f13638f;
        float f14 = fHeight / i14;
        while (i11 < i14) {
            float f15 = f13 + f14;
            if (canvas != null) {
                canvas.drawLine(0.0f, f15, i6, f15, paint);
            }
            i11++;
            f13 = f15;
        }
        try {
            String packageName = appWidgetProviderInfo.provider.getPackageName();
            gi.k.l(packageName, "provider.packageName");
            Drawable drawableForDensity = widgetExpandViewModel.f7410e.getPackageManager().getResourcesForApplication(packageName).getDrawableForDensity(appWidgetProviderInfo.icon, 480, null);
            if (drawableForDensity != null) {
                float dimensionPixelSize = widgetExpandViewModel.f7410e.getResources().getDimensionPixelSize(R.dimen.app_icon_size);
                float fWidth2 = rectF.width();
                float fHeight2 = rectF.height();
                if (fWidth2 > fHeight2) {
                    fWidth2 = fHeight2;
                }
                if (dimensionPixelSize > fWidth2) {
                    dimensionPixelSize = fWidth2;
                }
                int i15 = (int) dimensionPixelSize;
                int i16 = (i6 - i15) / 2;
                int i17 = (i10 - i15) / 2;
                drawableForDensity.setBounds(i16, i17, i16 + i15, i15 + i17);
                if (canvas != null) {
                    drawableForDensity.draw(canvas);
                }
            }
        } catch (Exception e3) {
            e3.printStackTrace();
        }
    }
}
