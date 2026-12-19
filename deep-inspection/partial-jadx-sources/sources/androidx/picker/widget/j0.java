package androidx.picker.widget;

import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.view.View;
import com.google.api.client.http.HttpStatusCodes;
import com.sec.android.app.launcher.R;
import java.util.Calendar;

/* JADX INFO: loaded from: classes.dex */
public final class j0 extends View {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Calendar f2619e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Paint f2620h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f2621i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f2622j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f2623k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int[] f2624l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f2625m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ SeslDatePicker f2626n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j0(SeslDatePicker seslDatePicker, Context context, TypedArray typedArray) {
        super(context);
        this.f2626n = seslDatePicker;
        this.f2624l = new int[7];
        this.f2619e = Calendar.getInstance();
        Resources resources = context.getResources();
        int dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.sesl_date_picker_month_day_label_text_size);
        int color = typedArray.getColor(6, resources.getColor(R.color.sesl_date_picker_normal_text_color_light));
        this.f2621i = color;
        this.f2622j = typedArray.getColor(10, resources.getColor(R.color.sesl_date_picker_sunday_text_color_light));
        ThreadLocal threadLocal = q0.p.f20480a;
        this.f2623k = q0.j.a(resources, R.color.sesl_date_picker_saturday_week_text_color_light, null);
        String str = seslDatePicker.S;
        if (str != null) {
            this.f2625m = str;
        } else {
            this.f2625m = zl.b.L();
        }
        Paint paint = new Paint();
        this.f2620h = paint;
        paint.setAntiAlias(true);
        paint.setColor(color);
        paint.setTextSize(dimensionPixelSize);
        paint.setTypeface(Typeface.create(Typeface.create("sec", 0), HttpStatusCodes.STATUS_CODE_BAD_REQUEST, false));
        paint.setTextAlign(Paint.Align.CENTER);
        paint.setStyle(Paint.Style.FILL);
        paint.setFakeBoldText(false);
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        int[] iArr;
        int i6;
        int i10;
        super.onDraw(canvas);
        SeslDatePicker seslDatePicker = this.f2626n;
        int i11 = seslDatePicker.B;
        if (i11 == 0) {
            return;
        }
        int i12 = (seslDatePicker.L * 2) / 3;
        int i13 = seslDatePicker.M / (i11 * 2);
        int i14 = 0;
        int i15 = 0;
        while (true) {
            int i16 = seslDatePicker.B;
            iArr = this.f2624l;
            if (i15 >= i16) {
                break;
            }
            char cCharAt = this.f2625m.charAt(i15);
            int i17 = (i15 + 2) % seslDatePicker.B;
            if (cCharAt == 'B') {
                iArr[i17] = this.f2623k;
            } else if (cCharAt != 'R') {
                iArr[i17] = this.f2621i;
            } else {
                iArr[i17] = this.f2622j;
            }
            i15++;
        }
        while (true) {
            int i18 = seslDatePicker.B;
            if (i14 >= i18) {
                return;
            }
            int i19 = (seslDatePicker.C + i14) % i18;
            Calendar calendar = this.f2619e;
            calendar.set(7, i19);
            String upperCase = seslDatePicker.f2432h0.format(calendar.getTime()).toUpperCase();
            if (seslDatePicker.f2443n) {
                i6 = ((((seslDatePicker.B - 1) - i14) * 2) + 1) * i13;
                i10 = seslDatePicker.F;
            } else {
                i6 = ((i14 * 2) + 1) * i13;
                i10 = seslDatePicker.F;
            }
            int i20 = i6 + i10;
            Paint paint = this.f2620h;
            paint.setColor(iArr[i19]);
            canvas.drawText(upperCase, i20, i12, paint);
            i14++;
        }
    }
}
