package el;

import android.app.PendingIntent;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.RemoteViews;
import android.widget.TextView;
import com.samsung.android.cocktailbar.CocktailHostView;
import com.samsung.android.cocktailbar.CocktailInfo;
import com.samsung.android.cocktailbar.CocktailProviderInfo;
import com.samsung.lib.edge.frameworkreflector.RemoteViewsReflector;
import com.sec.android.app.launcher.R;
import hk.y;
import java.net.MalformedURLException;
import java.net.URL;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends FrameLayout {

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final /* synthetic */ int f9885x = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ViewGroup f9886e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public View f9887h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public TextView f9888i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ImageView f9889j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ImageView f9890k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public ViewGroup f9891l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public c f9892m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public RelativeLayout f9893n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public View f9894o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public CocktailHostView f9895p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public cl.d f9896q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final ArrayList f9897r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f9898s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f9899t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f9900u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final androidx.appcompat.widget.d f9901v;
    public com.android.systemui.plugins.omni.b w;

    public d(Context context, cl.d dVar, int i6) {
        super(context);
        this.f9895p = null;
        this.f9897r = new ArrayList();
        this.f9899t = false;
        this.f9900u = -1;
        this.f9901v = new androidx.appcompat.widget.d(this, 0);
        this.w = new com.android.systemui.plugins.omni.b(12);
        this.f9896q = dVar;
        this.f9898s = i6;
        d(i6);
    }

    public static ComponentName b(String str, String str2) {
        String strSubstring;
        if (str2.contains("/")) {
            int iIndexOf = str2.indexOf("/");
            int length = str2.length();
            int i6 = length - iIndexOf;
            String strSubstring2 = str2.substring(0, iIndexOf);
            if (i6 > 0) {
                if (i6 <= 1 || str2.charAt(iIndexOf + 1) != '.') {
                    strSubstring = str2.substring(iIndexOf + 1, length);
                } else {
                    StringBuilder sbO = com.honeyspace.ui.common.parser.a.o(strSubstring2);
                    sbO.append(str2.substring(iIndexOf + 2, length));
                    strSubstring = sbO.toString();
                }
                str2 = strSubstring;
            }
            str = strSubstring2;
        }
        return new ComponentName(str, str2);
    }

    private void setPanelDescriptionScrollView(RelativeLayout.LayoutParams layoutParams) {
        this.f9899t = true;
        this.f9895p.setClickable(true);
        if (this.f9892m == null) {
            this.f9892m = new c(getContext());
        }
        if (this.f9893n == null) {
            this.f9893n = new RelativeLayout(getContext());
        }
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-1, -2);
        RelativeLayout.LayoutParams layoutParams3 = new RelativeLayout.LayoutParams(-2, -2);
        layoutParams3.addRule(13, -1);
        this.f9892m.addView(this.f9891l, layoutParams2);
        this.f9893n.addView(this.f9892m, layoutParams3);
        this.f9886e.addView(this.f9893n, layoutParams);
    }

    private void setPendingIntent(PendingIntent pendingIntent) {
        androidx.appcompat.widget.d dVar = this.f9901v;
        if (pendingIntent == null) {
            this.f9890k.setVisibility(8);
            this.f9887h.setOnClickListener(null);
            dVar.f1011h = null;
            Log.i("Edge.PanelDescriptionView", this.f9896q.getLabel() + " invalid pendingIntent");
            return;
        }
        if (this.f9888i.getVisibility() == 0) {
            this.f9888i.measure(0, 0);
            this.f9890k.setVisibility(0);
            int iC = ((c(getContext()) - getResources().getDimensionPixelSize(R.dimen.panel_description_layout_padding_right)) - getResources().getDimensionPixelSize(R.dimen.panel_description_layout_padding_left)) - getResources().getDimensionPixelSize(R.dimen.panel_title_navi_icon_size);
            if (iC < this.f9888i.getMeasuredWidth()) {
                LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) this.f9888i.getLayoutParams();
                layoutParams.width = iC;
                this.f9888i.setLayoutParams(layoutParams);
            }
        } else {
            this.f9890k.setVisibility(8);
        }
        if (dVar != null) {
            this.f9887h.setBackgroundResource(R.drawable.ripple_ic_description_navi_btn);
            this.f9887h.setOnClickListener(dVar);
            dVar.f1011h = pendingIntent;
        }
    }

    private void setTitle(String str) {
        ViewGroup.LayoutParams layoutParams = this.f9887h.getLayoutParams();
        layoutParams.width = c(getContext());
        this.f9887h.setLayoutParams(layoutParams);
        this.f9889j.setVisibility(8);
        TextView textView = this.f9888i;
        if (textView != null) {
            textView.setText(str);
            this.f9888i.setVisibility(0);
        }
    }

    private void setTitleIcon(Drawable drawable) {
        ViewGroup.LayoutParams layoutParams = this.f9887h.getLayoutParams();
        layoutParams.width = c(getContext());
        this.f9887h.setLayoutParams(layoutParams);
        this.f9888i.setVisibility(8);
        this.f9889j.setImageDrawable(drawable);
        this.f9889j.setVisibility(0);
    }

    public final void a(StringBuilder sb2, RemoteViews remoteViews, int i6) {
        this.f9899t = false;
        this.f9900u = -1;
        this.f9891l.removeAllViews();
        this.f9895p = new CocktailHostView(getContext(), this.f9896q.getCocktail());
        try {
            sb2.append(" helpview applied:");
            View viewApply = RemoteViewsReflector.apply(remoteViews, getContext(), this.f9895p, this.w);
            this.f9894o = viewApply;
            if (viewApply == null) {
                Log.e("Edge.PanelDescriptionView", "updateHelpView: helpView is null");
                return;
            }
            this.f9895p.addView(viewApply);
            this.f9891l.addView(this.f9895p);
            if (this.f9891l.getParent() != null) {
                ((ViewGroup) this.f9891l.getParent()).removeView(this.f9891l);
            }
            c cVar = this.f9892m;
            if (cVar != null) {
                if (cVar.getParent() != null) {
                    ((ViewGroup) this.f9892m.getParent()).removeView(this.f9892m);
                }
                this.f9892m.removeAllViews();
            }
            RelativeLayout relativeLayout = this.f9893n;
            if (relativeLayout != null && relativeLayout.getParent() != null) {
                ((ViewGroup) this.f9893n.getParent()).removeView(this.f9893n);
                this.f9893n.removeAllViews();
            }
            RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(c(getContext()), -1);
            layoutParams.addRule(3, R.id.panel_title_layout);
            if (this.f9898s == 1) {
                layoutParams.addRule(11);
            } else {
                layoutParams.addRule(9);
            }
            if (hi.a.Z(this.f9894o)) {
                this.f9886e.addView(this.f9891l, layoutParams);
            } else {
                sb2.append(", help scroll view applied.");
                setPanelDescriptionScrollView(layoutParams);
            }
            this.f9900u = i6;
        } catch (Exception e3) {
            Log.e("Edge.PanelDescriptionView", e3.getMessage(), e3);
            sb2.append(", inflate fail..: ");
            sb2.append(this.f9896q.getLabel());
        }
    }

    public final int c(Context context) {
        return !xj.a.f25724j || (xj.a.f25729o && y.j(context)) ? getResources().getDimensionPixelSize(R.dimen.panel_title_layout_width_phone_floating) : getResources().getDimensionPixelSize(R.dimen.panel_title_layout_width);
    }

    public final void d(int i6) {
        cl.d dVar = this.f9896q;
        if (dVar == null || dVar.getCocktail() == null) {
            Log.i("Edge.PanelDescriptionView", "init: invalid panel info-" + this.f9896q);
            return;
        }
        View viewInflate = LayoutInflater.from(getContext()).inflate(i6 == 0 ? R.layout.panel_description_layout_left : R.layout.panel_description_layout, this);
        this.f9886e = (ViewGroup) viewInflate.findViewById(R.id.description_container);
        this.f9887h = viewInflate.findViewById(R.id.panel_title_layout);
        this.f9889j = (ImageView) viewInflate.findViewById(R.id.panel_title_icon);
        this.f9888i = (TextView) viewInflate.findViewById(R.id.panel_title);
        this.f9890k = (ImageView) viewInflate.findViewById(R.id.panel_title_navi_icon);
        this.f9891l = (ViewGroup) viewInflate.findViewById(R.id.panel_help_container);
        j();
        g();
    }

    public final boolean e() {
        c cVar;
        return this.f9894o != null && ((cVar = this.f9892m) == null || cVar.getChildCount() == 0);
    }

    public final void f(String str, CocktailProviderInfo cocktailProviderInfo) {
        try {
            Intent intent = new Intent();
            intent.setComponent(b(cocktailProviderInfo.provider.getPackageName(), str));
            setPendingIntent(PendingIntent.getActivity(getContext(), 0, intent, 201326592));
        } catch (Exception e3) {
            Log.e("Edge.PanelDescriptionView", e3.getMessage(), e3);
        }
    }

    public final void g() {
        StringBuilder sb2 = new StringBuilder("updateHelpView: ");
        sb2.append(this.f9896q.getLabel());
        CocktailInfo cocktailInfo = this.f9896q.getCocktail().getCocktailInfo();
        if (cocktailInfo == null) {
            sb2.append(" cocktail info is null");
            Log.i("Edge.PanelDescriptionView", sb2.toString());
            this.f9900u = -1;
            this.f9894o = null;
            this.f9891l.removeAllViews();
            return;
        }
        if (this.f9896q.getCocktail().isPackageUpdated()) {
            this.f9900u = -1;
            sb2.append(" package changed ");
        }
        RemoteViews helpView = cocktailInfo.getHelpView();
        if (helpView == null) {
            this.f9900u = -1;
            this.f9891l.removeAllViews();
            sb2.append(" helpview is null");
            Log.i("Edge.PanelDescriptionView", sb2.toString());
            return;
        }
        int layoutId = helpView.getLayoutId();
        sb2.append(this.f9900u);
        sb2.append(" --> ");
        sb2.append(layoutId);
        if (layoutId != this.f9900u || hi.a.Z(this.f9894o) == this.f9899t) {
            a(sb2, helpView, layoutId);
        } else {
            try {
                sb2.append(" helpview reapplied");
                RemoteViewsReflector.reapply(helpView, getContext(), this.f9894o, this.w);
            } catch (Exception e3) {
                sb2.append(", reapply fail..: ");
                Log.e("Edge.PanelDescriptionView", e3.getMessage(), e3);
            }
        }
        Log.i("Edge.PanelDescriptionView", sb2.toString());
    }

    public final void h() {
        StringBuilder sb2 = new StringBuilder("updateNaviIcon: ");
        sb2.append(this.f9896q.getLabel());
        CocktailProviderInfo providerInfo = this.f9896q.getCocktail().getProviderInfo();
        if (providerInfo == null) {
            sb2.append(" providerInfo is null");
            Log.i("Edge.PanelDescriptionView", sb2.toString());
            return;
        }
        String str = providerInfo.launchOnClick;
        if (str == null) {
            sb2.append(" launchOnClick is null");
            this.f9890k.setVisibility(8);
            this.f9887h.setOnClickListener(null);
            this.f9901v.a();
            return;
        }
        sb2.append(" str=");
        sb2.append(str);
        this.f9890k.setContentDescription(getResources().getString(R.string.open_app) + " " + getResources().getString(R.string.tts_button));
        this.f9887h.setBackgroundResource(R.drawable.ripple_ic_description_navi_btn);
        boolean z2 = false;
        try {
            URL url = new URL(str);
            Intent intent = new Intent("android.intent.action.VIEW");
            intent.setData(Uri.parse(url.toString()));
            setPendingIntent(PendingIntent.getActivity(getContext(), 0, intent, 201326592));
            z2 = true;
        } catch (MalformedURLException unused) {
            Log.i("Edge.PanelDescriptionView", "launchOnclick is not URL");
        }
        if (z2) {
            Log.i("Edge.PanelDescriptionView", sb2.toString());
        } else {
            f(str, providerInfo);
            Log.i("Edge.PanelDescriptionView", sb2.toString());
        }
    }

    public final void i(cl.d dVar) {
        this.f9896q = dVar;
        j();
        g();
        ArrayList arrayList = this.f9897r;
        if (arrayList.isEmpty()) {
            return;
        }
        int size = arrayList.size();
        for (int i6 = 0; i6 < size; i6++) {
            Log.i("Edge.PanelDescriptionView", "applyDirtyChanged: " + arrayList.get(i6));
            k(((Integer) arrayList.get(i6)).intValue());
        }
        arrayList.clear();
    }

    public final void j() {
        if (this.f9896q.getCocktail().getProviderInfo().labelHide) {
            this.f9887h.setVisibility(4);
            return;
        }
        this.f9887h.setVisibility(0);
        this.f9887h.setOnClickListener(this.f9901v);
        if (this.f9896q.getTitleIcon() != null) {
            setTitleIcon(this.f9896q.getTitleIcon());
            this.f9889j.setContentDescription(this.f9896q.getLabel());
        } else {
            setTitle(this.f9896q.getLabel());
        }
        ImageView imageView = this.f9890k;
        if (imageView != null && imageView.getDrawable() != null) {
            this.f9890k.getDrawable().setAutoMirrored(true);
        }
        h();
    }

    public final void k(int i6) {
        CocktailHostView cocktailHostView = this.f9895p;
        if (cocktailHostView != null) {
            cocktailHostView.viewDataChanged(i6);
        }
    }

    public void setDirtyDataChanged(int i6) {
        this.f9897r.add(Integer.valueOf(i6));
    }
}
