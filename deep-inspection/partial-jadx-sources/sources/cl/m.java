package cl;

import android.content.Context;
import android.content.res.Configuration;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.Log;
import android.util.SparseArray;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.AbsListView;
import android.widget.FrameLayout;
import android.widget.RemoteViews;
import com.honeyspace.common.constants.ParserConstants;
import com.samsung.android.cocktailbar.Cocktail;
import com.samsung.android.cocktailbar.CocktailHostView;
import com.samsung.app.honeyspace.edge.ui.panel.RoundedPanelView;
import com.samsung.app.honeyspace.edge.ui.view.RefreshLayout;
import com.samsung.lib.edge.frameworkreflector.RemoteViewsReflector;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends f {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public CocktailHostView f4674i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public View f4675j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public RemoteViews f4676k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f4677l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public k f4678m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final SparseArray f4679n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public RefreshLayout f4680o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f4681p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public Handler f4682q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f4683r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final j f4684s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final k f4685t;

    public m(Context context, Cocktail cocktail) {
        super(context, cocktail);
        this.f4674i = null;
        this.f4677l = -1;
        this.f4678m = null;
        this.f4679n = new SparseArray();
        this.f4680o = null;
        this.f4681p = false;
        this.f4682q = null;
        this.f4684s = new j(0, this);
        this.f4685t = new k(this);
    }

    public static void q(StringBuilder sb2, View view) {
        if (view == null) {
            return;
        }
        try {
            sb2.append("V=");
            sb2.append(view);
            sb2.append(",");
            sb2.append(view.getWidth());
            sb2.append(",");
            sb2.append(view.getHeight());
            sb2.append(",");
            sb2.append(view.isLayoutRequested());
            ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
            if (layoutParams != null) {
                sb2.append(",");
                sb2.append(layoutParams.width);
                sb2.append(",");
                sb2.append(layoutParams.height);
            }
            sb2.append(ParserConstants.NEW_LINE);
            Object parent = view.getParent();
            if (TextUtils.equals(parent.getClass().getName(), "android.view.ViewRootImpl")) {
                sb2.append("<< END");
            } else {
                q(sb2, (View) parent);
            }
        } catch (Exception e3) {
            sb2.append("<< ERROR");
            Log.e("m", e3.toString());
        }
    }

    @Override // cl.f
    public final void a(Cocktail cocktail) {
        View viewO;
        Exception exc;
        super.a(cocktail);
        boolean zIsPackageUpdated = this.f4663b.isPackageUpdated();
        StringBuilder sb2 = this.f4668g;
        if (zIsPackageUpdated) {
            sb2.append(", P updated");
            l();
        } else {
            int i6 = this.f4664c.f4646i;
            if (((i6 == 1 || i6 == 4) || this.f4676k == null || this.f4681p) ? false : true) {
                this.f4667f = true;
                sb2.append("\nSkip");
                Log.i("m", sb2.toString());
                return;
            }
        }
        if (this.f4663b.getCocktailInfo() == null) {
            return;
        }
        RemoteViews contentView = this.f4663b.getCocktailInfo().getContentView();
        this.f4676k = contentView;
        if (contentView == null) {
            sb2.append("\nContentView null");
            Log.i("m", sb2.toString());
            return;
        }
        Context contextA = hk.f.b().a();
        p(sb2);
        int layoutId = this.f4676k.getLayoutId();
        if (layoutId != this.f4677l || this.f4681p) {
            viewO = null;
            exc = null;
        } else {
            try {
                viewO = s(contextA, sb2);
                exc = null;
            } catch (Exception e3) {
                exc = e3;
                viewO = null;
            }
        }
        if (viewO == null) {
            this.f4665d.removeAllViews();
            if (this.f4679n.size() == 0) {
                this.f4680o = null;
                Handler handler = this.f4682q;
                if (handler != null) {
                    handler.removeCallbacks(this.f4684s);
                    this.f4682q = null;
                }
            } else {
                RefreshLayout refreshLayout = this.f4680o;
                if (refreshLayout == null) {
                    LayoutInflater.from(contextA).inflate(R.layout.panel_body_layout, this.f4664c);
                    RefreshLayout refreshLayout2 = (RefreshLayout) this.f4664c.findViewById(R.id.swipe_container);
                    this.f4680o = refreshLayout2;
                    refreshLayout2.setOnRefreshListener(this.f4685t);
                    this.f4680o.setEnabled(false);
                } else {
                    ViewGroup viewGroup = (ViewGroup) refreshLayout.getParent();
                    if (viewGroup != null) {
                        viewGroup.removeView(this.f4680o);
                    }
                    this.f4665d.addView(this.f4680o);
                }
            }
            r(contextA);
            k(layoutId);
            try {
                viewO = o(contextA, layoutId);
                if (viewO == null) {
                    sb2.append("\ncontent null");
                    Log.i("m", sb2.toString());
                    return;
                } else {
                    j(viewO);
                    i(sb2);
                }
            } catch (Exception e10) {
                exc = e10;
            }
        }
        this.f4677l = layoutId;
        if (exc != null) {
            Log.w("m", "Ex=", exc);
        }
        if (this.f4675j != viewO) {
            sb2.append(", CV change");
            this.f4665d.removeView(this.f4675j);
            this.f4675j = viewO;
        }
        this.f4664c.requestFocus();
        this.f4667f = false;
        this.f4681p = false;
        sb2.append(" }");
        Log.i("m", sb2.toString());
    }

    @Override // cl.f
    public final void c() {
        this.f4678m = null;
        RemoteViews remoteViews = this.f4676k;
        if (remoteViews != null) {
            remoteViews.removeAllViews(this.f4677l);
        }
        this.f4676k = null;
        this.f4667f = true;
        this.f4677l = -1;
    }

    @Override // cl.f
    public final void d(Cocktail cocktail, int i6) {
        if ((i6 == 1 || i6 == 4) && this.f4667f) {
            a(cocktail);
        }
        RefreshLayout refreshLayout = this.f4680o;
        if (refreshLayout != null) {
            refreshLayout.setRefreshing(false);
            this.f4680o.setEnabled(i6 == 1);
            Handler handler = this.f4682q;
            if (handler != null) {
                handler.removeCallbacks(this.f4684s);
                this.f4682q = null;
            }
        }
    }

    @Override // cl.f
    public final void e() {
        super.e();
        l();
    }

    @Override // cl.f
    public final void f() {
        l();
    }

    @Override // cl.f
    public final void h(Configuration configuration) {
    }

    /* JADX WARN: Code duplicated, block: B:9:0x002a  */
    public final void i(StringBuilder sb2) {
        ViewParent parent;
        View view;
        ViewGroup viewGroup;
        ViewGroup viewGroup2;
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
        if (this.f4680o == null) {
            sb2.append(", add B");
            RoundedPanelView roundedPanelView = this.f4665d;
            View view2 = this.f4674i;
            if (view2 != null && roundedPanelView != null && (parent = view2.getParent()) != null && !roundedPanelView.equals(parent)) {
                ((ViewGroup) view2.getParent()).removeView(view2);
            }
            this.f4665d.addView((View) this.f4674i, (ViewGroup.LayoutParams) layoutParams);
            return;
        }
        sb2.append(", add SW");
        RefreshLayout refreshLayout = this.f4680o;
        View view3 = this.f4674i;
        if (view3 != null) {
            refreshLayout.getClass();
            if (refreshLayout.equals(view3.getParent())) {
                Log.i("Edge.RefreshLayout", "putTargetView: view already in layout");
            } else {
                view = refreshLayout.T;
                if (view != null && (viewGroup2 = (ViewGroup) view.getParent()) != null) {
                    viewGroup2.removeView(refreshLayout.T);
                }
                if (view3 != null && (viewGroup = (ViewGroup) view3.getParent()) != null) {
                    viewGroup.removeView(view3);
                }
                refreshLayout.T = view3;
                refreshLayout.addView(view3, layoutParams);
            }
        } else {
            view = refreshLayout.T;
            if (view != null) {
                viewGroup2.removeView(refreshLayout.T);
            }
            if (view3 != null) {
                viewGroup.removeView(view3);
            }
            refreshLayout.T = view3;
            refreshLayout.addView(view3, layoutParams);
        }
        ViewGroup viewGroup3 = (ViewGroup) this.f4680o.getParent();
        if (viewGroup3 != null) {
            viewGroup3.removeView(this.f4680o);
        }
        this.f4665d.addView(this.f4680o);
    }

    public final void j(View view) {
        if (this.f4674i.equals(view.getParent())) {
            return;
        }
        this.f4668g.append(", B addView");
        ViewGroup viewGroup = (ViewGroup) view.getParent();
        if (viewGroup != null) {
            viewGroup.removeView(view);
        }
        this.f4674i.removeAllViews();
        this.f4674i.addView(view);
    }

    public final void k(int i6) {
        StringBuilder sb2 = this.f4668g;
        sb2.append("\nCV id=");
        sb2.append(this.f4663b.getCocktailId());
        sb2.append(" w=");
        i4.e.u(sb2, this.f4663b.getProviderInfo().cocktailWidth, ", lid=", i6, ", mlid=");
        sb2.append(this.f4677l);
    }

    public final void l() {
        this.f4675j = null;
        this.f4674i = null;
        this.f4678m = null;
        this.f4680o = null;
        RemoteViews remoteViews = this.f4676k;
        if (remoteViews != null) {
            remoteViews.removeAllViews(this.f4677l);
            this.f4676k = null;
        }
        this.f4677l = -1;
    }

    public final void m(Cocktail cocktail) {
        SparseArray sparseArray = this.f4679n;
        if (sparseArray.size() <= 0) {
            if (this.f4680o != null) {
                this.f4681p = true;
                a(cocktail);
                return;
            }
            return;
        }
        if (this.f4680o == null) {
            this.f4681p = true;
            a(cocktail);
        }
        RefreshLayout refreshLayout = this.f4680o;
        if (refreshLayout != null) {
            refreshLayout.U.clear();
            int size = sparseArray.size();
            for (int i6 = 0; i6 < size; i6++) {
                this.f4680o.setListViewId(sparseArray.keyAt(i6));
            }
        }
    }

    public final void n(long j10) {
        if (this.f4682q == null) {
            this.f4682q = new Handler(Looper.getMainLooper());
        }
        this.f4682q.postDelayed(this.f4684s, j10);
    }

    public final View o(Context context, int i6) {
        int i10 = this.f4677l;
        StringBuilder sb2 = this.f4668g;
        if (i6 == i10 && this.f4681p) {
            sb2.append(", R2 reapply");
            RemoteViewsReflector.reapply(this.f4676k, context, this.f4675j, this.f4678m);
            return this.f4675j;
        }
        sb2.append(", R2 apply");
        k kVar = new k(this);
        this.f4678m = kVar;
        View viewApply = RemoteViewsReflector.apply(this.f4676k, context, this.f4674i, kVar);
        t(viewApply);
        return viewApply;
    }

    public final void p(StringBuilder sb2) {
        try {
            sb2.append(", P=");
            sb2.append(this.f4664c.getHeight());
            sb2.append(",");
            ViewGroup.LayoutParams layoutParams = this.f4664c.getLayoutParams();
            if (layoutParams != null) {
                sb2.append(layoutParams.width);
                sb2.append(",");
                sb2.append(layoutParams.height);
            }
            if (this.f4674i != null) {
                sb2.append(", B=");
                sb2.append(this.f4674i.getHeight());
                sb2.append(",");
                ViewGroup.LayoutParams layoutParams2 = this.f4674i.getLayoutParams();
                if (layoutParams2 != null) {
                    sb2.append(layoutParams2.width);
                    sb2.append(",");
                    sb2.append(layoutParams2.height);
                }
            }
            if (this.f4675j != null) {
                sb2.append(", C=");
                sb2.append(this.f4675j.getHeight());
                sb2.append(",");
                ViewGroup.LayoutParams layoutParams3 = this.f4675j.getLayoutParams();
                if (layoutParams3 != null) {
                    sb2.append(layoutParams3.width);
                    sb2.append(",");
                    sb2.append(layoutParams3.height);
                }
            }
        } catch (Exception e3) {
            sb2.append("\nPrint E");
            Log.e("m", e3.toString());
        }
    }

    public final void r(Context context) {
        CocktailHostView cocktailHostView = this.f4674i;
        if (cocktailHostView == null) {
            this.f4674i = new CocktailHostView(context, this.f4663b);
        } else {
            cocktailHostView.setCocktail(this.f4663b);
        }
    }

    public final View s(Context context, StringBuilder sb2) {
        if (this.f4675j.getHeight() != 0 || this.f4667f) {
            sb2.append(", R1 reapply");
            RemoteViewsReflector.reapply(this.f4676k, context, this.f4675j, this.f4678m);
            this.f4675j.requestLayout();
            return this.f4675j;
        }
        StringBuilder sb3 = new StringBuilder();
        q(sb3, this.f4675j);
        Log.e("m", sb3.toString());
        sb2.append(", zero H");
        this.f4675j = null;
        this.f4674i = null;
        return null;
    }

    public final void t(View view) {
        SparseArray sparseArray = this.f4679n;
        if (sparseArray.size() == 0) {
            Log.i("m", "updateRefreshScrollListener: target empty");
            return;
        }
        int size = sparseArray.size();
        for (int i6 = 0; i6 < size; i6++) {
            int iKeyAt = sparseArray.keyAt(i6);
            if (view == null) {
                Log.i("m", "setRefreshScrollListener: invalid targetView");
            } else {
                View viewFindViewById = view.findViewById(iKeyAt);
                if (viewFindViewById instanceof AbsListView) {
                    ((AbsListView) viewFindViewById).setOnScrollListener(new l(this, iKeyAt));
                }
            }
        }
    }

    public final void u(int i6) {
        CocktailHostView cocktailHostView = this.f4674i;
        if (cocktailHostView != null) {
            cocktailHostView.viewDataChanged(i6);
        }
        RefreshLayout refreshLayout = this.f4680o;
        if (refreshLayout != null) {
            refreshLayout.setRefreshing(false);
            this.f4680o.setEnabled(false);
            Handler handler = this.f4682q;
            if (handler != null) {
                handler.removeCallbacks(this.f4684s);
                this.f4682q = null;
            }
        }
    }
}
