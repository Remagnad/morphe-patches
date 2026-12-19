package s9;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.util.TypedValue;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.search.ui.honeypot.presentation.content.AppLabelTextView;
import com.honeyspace.ui.common.FontScaleMapper;
import com.honeyspace.ui.common.ModelFeature;
import com.sec.android.app.launcher.R;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class b implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HashMap f22097e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f22098h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final a f22099i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public a f22100j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f22101k;

    public b() {
        HashMap map = new HashMap();
        map.put(e(0, 3), new a(0.32d, 0.618d, 0.154d, 0.054d, 0.0d, 0.0d, 0.154d, 14.5f, 1.18d));
        map.put(e(0, 4), new a(0.24d, 0.707d, 0.17d, 0.073d, 0.0d, 0.0d, 0.17d, 11.5f, 1.34d));
        map.put(e(0, 5), new a(0.19d, 0.787d, 0.207d, 0.09d, 0.0d, 0.0d, 0.207d, 11.5f, 1.666d));
        map.put(e(0, 6), new a(0.16d, 0.85d, 0.37d, 0.11d, 0.0d, 0.0d, 0.37d, 11.5f, 2.037d));
        map.put(e(0, 7), new a(0.135d, 0.87d, 0.5d, 0.13d, 0.0d, 0.0d, 0.5d, 11.5f, 2.39d));
        map.put(e(1, 3), new a(0.3d, 0.26d, 0.0d, 0.0d, 0.02d, 0.04d, 0.0d, 14.5f, 0.41d));
        map.put(e(1, 4), new a(0.22d, 0.28d, 0.0d, 0.0d, 0.03d, 0.06d, 0.0d, 11.5f, 0.49d));
        map.put(e(1, 5), new a(0.17d, 0.36d, 0.0d, 0.0d, 0.035d, 0.07d, 0.0d, 11.5f, 0.62d));
        map.put(e(1, 6), new a(0.148d, 0.416d, 0.0d, 0.0d, 0.041d, 0.063d, 0.0d, 11.0f, 0.73d));
        map.put(e(1, 7), new a(0.125d, 0.494d, 0.0d, 0.0d, 0.049d, 0.074d, 0.0d, 11.0f, 0.864d));
        map.put(e(2, 4), new a(0.238d, 0.426d, 0.103d, 0.036d, 0.0d, 0.0d, 0.103d, 13.0f, 0.792d));
        map.put(e(2, 5), new a(0.194d, 0.538d, 0.13d, 0.046d, 0.0d, 0.0d, 0.13d, 13.0f, 1.0d));
        map.put(e(2, 6), new a(0.16d, 0.623d, 0.247d, 0.064d, 0.0d, 0.0d, 0.247d, 13.0f, 1.413d));
        map.put(e(2, 7), new a(0.133d, 0.63d, 0.25d, 0.065d, 0.0d, 0.0d, 0.25d, 13.0f, 1.413d));
        map.put(e(2, 8), new a(0.116d, 0.725d, 0.287d, 0.075d, 0.0d, 0.0d, 0.287d, 13.0f, 1.625d));
        map.put(e(2, 9), new a(0.101d, 0.742d, 0.371d, 0.085d, 0.0d, 0.0d, 0.371d, 13.0f, 1.857d));
        map.put(e(2, 10), new a(0.091d, 0.825d, 0.412d, 0.095d, 0.0d, 0.0d, 0.412d, 13.0f, 2.06d));
        map.put(e(2, 11), new a(0.081d, 0.714d, 0.571d, 0.107d, 0.0d, 0.0d, 0.571d, 12.0f, 2.32d));
        map.put(e(2, 12), new a(0.074d, 0.784d, 0.627d, 0.117d, 0.0d, 0.0d, 0.627d, 12.0f, 2.55d));
        map.put(e(3, 4), new a(0.241d, 0.285d, 0.064d, 0.029d, 0.0d, 0.0d, 0.064d, 13.0f, 0.541d));
        map.put(e(3, 5), new a(0.191d, 0.36d, 0.08d, 0.037d, 0.0d, 0.0d, 0.08d, 13.0f, 0.683d));
        map.put(e(3, 6), new a(0.158d, 0.436d, 0.097d, 0.045d, 0.0d, 0.0d, 0.097d, 13.0f, 0.827d));
        map.put(e(3, 7), new a(0.134d, 0.513d, 0.115d, 0.053d, 0.0d, 0.0d, 0.115d, 13.0f, 0.973d));
        map.put(e(3, 8), new a(0.116d, 0.591d, 0.132d, 0.061d, 0.0d, 0.0d, 0.132d, 13.0f, 1.12d));
        map.put(e(3, 9), new a(0.103d, 0.666d, 0.149d, 0.068d, 0.0d, 0.0d, 0.149d, 13.0f, 1.264d));
        map.put(e(3, 10), new a(0.091d, 0.649d, 0.259d, 0.077d, 0.0d, 0.0d, 0.259d, 13.0f, 1.428d));
        map.put(e(3, 11), new a(0.083d, 0.714d, 0.285d, 0.085d, 0.0d, 0.0d, 0.285d, 13.0f, 1.57d));
        map.put(e(3, 12), new a(0.076d, 0.781d, 0.312d, 0.093d, 0.0d, 0.0d, 0.312d, 13.0f, 1.718d));
        map.put(e(4, 4), new a(0.238d, 0.402d, 0.082d, 0.041d, 0.0d, 0.0d, 0.082d, 14.5f, 0.764d));
        map.put(e(4, 5), new a(0.188d, 0.508d, 0.103d, 0.051d, 0.0d, 0.0d, 0.103d, 14.5f, 0.965d));
        map.put(e(4, 6), new a(0.16d, 0.604d, 0.145d, 0.062d, 0.0d, 0.0d, 0.145d, 11.5f, 1.15d));
        map.put(e(4, 7), new a(0.133d, 0.642d, 0.208d, 0.074d, 0.0d, 0.0d, 0.208d, 11.5f, 1.35d));
        map.put(e(4, 8), new a(0.115d, 0.742d, 0.242d, 0.085d, 0.0d, 0.0d, 0.242d, 11.5f, 1.57d));
        map.put(e(4, 10), new a(0.09d, 0.727d, 0.418d, 0.11d, 0.0d, 0.0d, 0.418d, 11.5f, 2.0d));
        map.put(e(5, 4), new a(0.235d, 0.34d, 0.07d, 0.035d, 0.0d, 0.0d, 0.07d, 14.5f, 0.65d));
        map.put(e(5, 5), new a(0.19d, 0.426d, 0.088d, 0.044d, 0.0d, 0.0d, 0.088d, 14.5f, 0.808d));
        map.put(e(5, 6), new a(0.16d, 0.508d, 0.122d, 0.052d, 0.0d, 0.0d, 0.122d, 11.5f, 0.956d));
        map.put(e(5, 7), new a(0.135d, 0.604d, 0.145d, 0.062d, 0.0d, 0.0d, 0.145d, 11.5f, 1.135d));
        map.put(e(5, 8), new a(0.115d, 0.69d, 0.166d, 0.071d, 0.0d, 0.0d, 0.166d, 11.5f, 1.3d));
        map.put(e(5, 10), new a(0.092d, 0.787d, 0.257d, 0.09d, 0.0d, 0.0d, 0.257d, 11.5f, 1.666d));
        this.f22097e = map;
        a aVar = new a(0.24d, 0.705d, 0.17d, 0.085d, 0.0d, 0.0d, 0.17d, 12.0f, 1.34d);
        this.f22099i = aVar;
        this.f22100j = aVar;
    }

    public static String e(int i6, int i10) {
        return i6 + "," + i10;
    }

    public final void a(ImageView imageView) {
        imageView.getLayoutParams().height = (int) (((double) d()) * this.f22100j.f22079b);
        imageView.getLayoutParams().width = (int) (((double) d()) * this.f22100j.f22079b);
        ViewGroup.MarginLayoutParams marginLayoutParams = new ViewGroup.MarginLayoutParams(imageView.getLayoutParams());
        marginLayoutParams.setMargins((int) (((double) d()) * this.f22100j.f22082e), (int) (((double) d()) * this.f22100j.f22080c), (int) (((double) d()) * this.f22100j.f22083f), (int) (((double) d()) * this.f22100j.f22081d));
        imageView.setLayoutParams(new LinearLayout.LayoutParams(marginLayoutParams));
    }

    public final void b(Context context, AppLabelTextView appLabelTextView) {
        appLabelTextView.setPadding(0, 0, 0, (int) (((double) d()) * this.f22100j.f22084g));
        int textSize = (int) appLabelTextView.getTextSize();
        if (!this.f22101k) {
            textSize = (int) ((this.f22100j.f22085h * Resources.getSystem().getDisplayMetrics().density) + 0.5f);
        }
        appLabelTextView.setTextSize(0, FontScaleMapper.INSTANCE.getScaleValue(context) * textSize);
    }

    public final void c(LinearLayout linearLayout) {
        LogTagBuildersKt.info(this, "getAppTrayWidth " + d());
        LogTagBuildersKt.info(this, "getAppTrayHeight " + ((int) (((double) d()) * this.f22100j.f22086i)));
        if (d() == 0 || ((int) (((double) d()) * this.f22100j.f22086i)) == 0) {
            return;
        }
        linearLayout.setMinimumHeight((int) (((double) d()) * this.f22100j.f22086i));
        linearLayout.getLayoutParams().width = d();
    }

    public final int d() {
        return (int) (((double) this.f22098h) * this.f22100j.f22078a);
    }

    public final void f(boolean z2) {
        this.f22101k = z2;
    }

    public final void g(int i6, Resources resources) {
        float fraction;
        int dimension;
        int i10;
        Configuration configuration = resources.getConfiguration();
        gi.k.l(configuration, "resources.configuration");
        int i11 = 0;
        int i12 = configuration.orientation == 1 ? 1 : 0;
        if (!this.f22101k) {
            Rune.Companion companion = Rune.Companion;
            if (companion.getSUPPORT_TABLET_TYPE()) {
                if (i12 != 0) {
                    i11 = 2;
                } else {
                    i10 = 3;
                    i11 = i10;
                }
            } else if (companion.getSUPPORT_FOLDABLE_COVER_HOME() && configuration.semDisplayDeviceType == 0) {
                i10 = i12 != 0 ? 4 : 5;
                i11 = i10;
            } else {
                i11 = i12 ^ 1;
            }
        }
        String strE = e(i11, i6);
        LogTagBuildersKt.info(this, "updateConfiguration " + strE);
        Object orDefault = this.f22097e.getOrDefault(strE, this.f22099i);
        gi.k.l(orDefault, "ratioMap.getOrDefault(key, defaultRatio)");
        this.f22100j = (a) orDefault;
        Configuration configuration2 = resources.getConfiguration();
        gi.k.l(configuration2, "resources.configuration");
        int dimensionPixelOffset = this.f22101k ? resources.getDimensionPixelOffset(R.dimen.dex_popup_width) : configuration2.screenWidthDp;
        TypedValue typedValue = new TypedValue();
        resources.getValue(R.dimen.guideline_root_left_percent, typedValue, true);
        int i13 = dimensionPixelOffset * ((int) (1 - (typedValue.getFloat() * 2)));
        boolean z2 = this.f22101k;
        if (!z2) {
            i13 = (i13 * configuration2.densityDpi) / 160;
        }
        if (z2) {
            fraction = resources.getDimension(R.dimen.search_bar_padding_horizontal);
        } else {
            ModelFeature.Companion companion2 = ModelFeature.Companion;
            if (companion2.isTabletModel()) {
                if (resources.getConfiguration().orientation == 1) {
                    fraction = resources.getFraction(R.fraction.search_bar_padding_start_end_ratio, i13, 1);
                } else {
                    dimension = (i13 - ((int) resources.getDimension(R.dimen.search_bar_width_tablet_landscape))) / 2;
                }
                LogTagBuildersKt.info(this, "deviceWidthPx : " + i13 + " parentMarginPx : " + dimension);
                this.f22098h = i13 - (dimension * 2);
            }
            fraction = (companion2.isFoldModel() || resources.getConfiguration().orientation == 2) ? resources.getFraction(R.fraction.search_bar_padding_start_end_ratio, i13, 1) : resources.getDimension(R.dimen.search_bar_padding_horizontal);
        }
        dimension = (int) fraction;
        LogTagBuildersKt.info(this, "deviceWidthPx : " + i13 + " parentMarginPx : " + dimension);
        this.f22098h = i13 - (dimension * 2);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "AppIconStyleManager";
    }
}
