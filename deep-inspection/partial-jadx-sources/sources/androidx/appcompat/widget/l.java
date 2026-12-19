package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class l extends FrameLayout implements o {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ViewGroup f1127e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final TextView f1128h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final View f1129i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public CharSequence f1130j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public String f1131k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ n f1132l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(n nVar, Context context) {
        super(context);
        this.f1132l = nVar;
        View mVar = nVar.D ? new m(nVar, context) : new k(nVar, context);
        this.f1129i = mVar;
        addView(mVar, new FrameLayout.LayoutParams(-2, -2));
        Resources resources = getResources();
        if (mVar instanceof k) {
            this.f1130j = mVar.getContentDescription();
            this.f1131k = ((Object) this.f1130j) + " , " + resources.getString(R.string.sesl_action_menu_overflow_badge_description);
        }
        if (TextUtils.isEmpty(this.f1130j)) {
            CharSequence string = resources.getString(R.string.sesl_action_menu_overflow_description);
            this.f1130j = string;
            mVar.setContentDescription(string);
        }
        ViewGroup viewGroup = (ViewGroup) ((LayoutInflater) context.getSystemService("layout_inflater")).inflate(R.layout.sesl_action_menu_item_badge, (ViewGroup) this, false);
        this.f1127e = viewGroup;
        this.f1128h = (TextView) viewGroup.getChildAt(0);
        addView(viewGroup);
    }

    @Override // androidx.appcompat.widget.o
    public final boolean a() {
        return false;
    }

    @Override // androidx.appcompat.widget.o
    public final boolean b() {
        return false;
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        float dimension;
        super.onConfigurationChanged(configuration);
        Resources resources = getResources();
        float dimension2 = (int) resources.getDimension(R.dimen.sesl_menu_item_badge_text_size);
        TextView textView = this.f1128h;
        textView.setTextSize(0, dimension2);
        ViewGroup viewGroup = this.f1127e;
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) viewGroup.getLayoutParams();
        CharSequence text = textView.getText();
        if (text == null || text.toString() == null) {
            float dimension3 = resources.getDimension(R.dimen.sesl_badge_default_width);
            if (text != null) {
                dimension = resources.getDimension(R.dimen.sesl_badge_additional_width) * text.length();
            } else {
                dimension = 0.0f;
            }
            marginLayoutParams.width = (int) (dimension3 + dimension);
            marginLayoutParams.height = (int) (resources.getDimension(R.dimen.sesl_badge_additional_width) + resources.getDimension(R.dimen.sesl_badge_default_width));
            marginLayoutParams.topMargin = (int) getResources().getDimension(R.dimen.sesl_menu_item_number_badge_top_margin);
            marginLayoutParams.setMarginEnd((int) resources.getDimension(R.dimen.sesl_menu_item_number_badge_end_margin));
        } else {
            marginLayoutParams.width = (int) resources.getDimension(R.dimen.sesl_menu_item_badge_size);
            marginLayoutParams.height = (int) resources.getDimension(R.dimen.sesl_menu_item_badge_size);
        }
        viewGroup.setLayoutParams(marginLayoutParams);
        View view = this.f1129i;
        boolean z2 = view instanceof k;
        if (z2) {
            this.f1130j = getContentDescription();
            this.f1131k = ((Object) this.f1130j) + " , " + resources.getString(R.string.sesl_action_menu_overflow_badge_description);
        }
        if (TextUtils.isEmpty(this.f1130j)) {
            this.f1130j = resources.getString(R.string.sesl_action_menu_overflow_description);
            this.f1131k = ((Object) this.f1130j) + " , " + resources.getString(R.string.sesl_action_menu_overflow_badge_description);
        }
        if (viewGroup.getVisibility() == 0) {
            if (z2) {
                view.setContentDescription(this.f1131k);
            }
        } else if (z2) {
            view.setContentDescription(this.f1130j);
        }
    }
}
