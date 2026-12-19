package fm;

import android.R;
import android.app.Dialog;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Paint;
import android.graphics.RectF;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.ContextThemeWrapper;
import android.view.View;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.appcompat.widget.v4;
import nn.t;
import nn.x;
import nn.y;

/* JADX INFO: loaded from: classes2.dex */
public abstract class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final t f11270a = new t(new nn.s());

    public static Dialog a(Context context) {
        TypedValue typedValue = new TypedValue();
        context.getTheme().resolveAttribute(R.attr.dialogTheme, typedValue, true);
        ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(new ContextThemeWrapper(context, typedValue.resourceId), com.sec.android.app.launcher.R.style.BranchDeepViewFragment);
        Dialog dialog = new Dialog(contextThemeWrapper, 0);
        Object obj = n0.g.f17990a;
        dialog.getWindow().setBackgroundDrawable(o0.b.b(contextThemeWrapper, com.sec.android.app.launcher.R.drawable.branch_deepview_background));
        return dialog;
    }

    public static void b(View view, Bundle bundle, androidx.activity.e eVar) {
        j jVar = (j) bundle.getParcelable("link");
        if (jVar == null) {
            return;
        }
        TextView textView = (TextView) view.findViewById(com.sec.android.app.launcher.R.id.branch_deepview_app_name);
        if (textView != null) {
            e(textView, jVar.f11284k);
        }
        ImageView imageView = (ImageView) view.findViewById(com.sec.android.app.launcher.R.id.branch_deepview_app_icon);
        if (imageView != null) {
            d(imageView, jVar.f11285l, com.sec.android.app.launcher.R.dimen.branch_deepview_app_icon_corners);
        }
        TextView textView2 = (TextView) view.findViewById(com.sec.android.app.launcher.R.id.branch_deepview_title);
        if (textView2 != null) {
            e(textView2, jVar.f11281h);
        }
        TextView textView3 = (TextView) view.findViewById(com.sec.android.app.launcher.R.id.branch_deepview_description);
        if (textView3 != null) {
            e(textView3, jVar.f11282i);
        }
        TextView textView4 = (TextView) view.findViewById(com.sec.android.app.launcher.R.id.branch_deepview_extra);
        if (textView4 != null) {
            e(textView4, jVar.f11296x);
        }
        ImageView imageView2 = (ImageView) view.findViewById(com.sec.android.app.launcher.R.id.branch_deepview_image);
        if (imageView2 != null) {
            String strSubstring = jVar.f11283j;
            if (strSubstring != null && strSubstring.equals(jVar.f11285l) && strSubstring.endsWith("=s90")) {
                strSubstring = strSubstring.substring(0, strSubstring.length() - 4);
            }
            d(imageView2, strSubstring, com.sec.android.app.launcher.R.dimen.branch_deepview_image_corners);
        }
        Button button = (Button) view.findViewById(com.sec.android.app.launcher.R.id.branch_deepview_button);
        if (button == null) {
            throw new IllegalStateException("Call to action button is missing!");
        }
        button.setOnClickListener(new c(jVar, view, eVar));
        View viewFindViewById = view.findViewById(com.sec.android.app.launcher.R.id.branch_deepview_close);
        if (viewFindViewById != null) {
            viewFindViewById.setOnClickListener(new f.f(10, eVar));
        }
    }

    public static int c(Resources resources, int i6, float f10) {
        int size = View.MeasureSpec.getSize(i6);
        int mode = View.MeasureSpec.getMode(i6);
        int i10 = (int) (f10 * resources.getDisplayMetrics().heightPixels);
        if (mode == Integer.MIN_VALUE) {
            size = Math.min(i10, size);
        } else if (mode != 1073741824) {
            size = i10;
        }
        return View.MeasureSpec.makeMeasureSpec(size, 1073741824);
    }

    public static void d(ImageView imageView, String str, int i6) {
        Context context = imageView.getContext();
        Resources resources = context.getResources();
        p3.f fVar = new p3.f(context);
        fVar.setArrowEnabled(false);
        float dimension = resources.getDimension(com.sec.android.app.launcher.R.dimen.branch_deepview_loading_radius);
        p3.e eVar = fVar.f19617e;
        eVar.f19611h = dimension;
        fVar.invalidateSelf();
        float dimension2 = resources.getDimension(com.sec.android.app.launcher.R.dimen.branch_deepview_loading_stroke);
        new RectF();
        Paint paint = new Paint();
        Paint paint2 = new Paint();
        Paint paint3 = new Paint();
        paint.setStrokeCap(Paint.Cap.SQUARE);
        paint.setAntiAlias(true);
        paint.setStyle(Paint.Style.STROKE);
        paint2.setStyle(Paint.Style.FILL);
        paint2.setAntiAlias(true);
        paint3.setColor(0);
        paint.setStrokeWidth(dimension2);
        fVar.invalidateSelf();
        Object obj = n0.g.f17990a;
        eVar.f19609f = new int[]{o0.c.a(context, com.sec.android.app.launcher.R.color.branch_deepview_loading)};
        fVar.invalidateSelf();
        fVar.start();
        imageView.setImageDrawable(fVar);
        nn.p pVarA = null;
        if (str != null) {
            try {
                v4 v4Var = new v4();
                v4Var.e(null, str);
                pVarA = v4Var.a();
            } catch (IllegalArgumentException unused) {
            }
        }
        if (pVarA == null) {
            imageView.setVisibility(8);
            return;
        }
        w8.h hVar = new w8.h();
        hVar.i(pVarA);
        y yVarA = hVar.a();
        t tVar = f11270a;
        tVar.getClass();
        x.e(tVar, yVarA, false).b(new e(imageView, i6, resources));
    }

    public static void e(TextView textView, String str) {
        if (TextUtils.isEmpty(str)) {
            textView.setVisibility(8);
        } else {
            textView.setText(str);
        }
    }
}
