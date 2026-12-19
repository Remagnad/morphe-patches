package oj;

import android.app.Activity;
import android.app.SearchManager;
import android.content.ComponentCallbacks2;
import android.content.ComponentName;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.text.InputFilter;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.SpinnerAdapter;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatSpinner;
import androidx.appcompat.widget.SearchView;
import androidx.databinding.DataBindingUtil;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.sdk.source.OpenThemeDataSource;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.util.SearchInputFilter;
import com.samsung.app.honeyspace.edge.appsedge.ui.setting.viewmodel.AvailableListViewModel;
import com.sec.android.app.launcher.R;
import jc.q1;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import y0.y0;

/* JADX INFO: loaded from: classes2.dex */
public final class k implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f19452e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final AvailableListViewModel f19453h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f19454i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final mm.j f19455j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Handler f19456k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public RelativeLayout f19457l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public LinearLayout f19458m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public AppCompatSpinner f19459n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public TextView f19460o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public FrameLayout f19461p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public SearchView f19462q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public EditText f19463r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public long f19464s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final InputMethodManager f19465t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public androidx.activity.result.d f19466u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final q1 f19467v;

    public k(Context context, AvailableListViewModel availableListViewModel) {
        gi.k.m(context, "context");
        gi.k.m(availableListViewModel, "viewModel");
        this.f19452e = context;
        this.f19453h = availableListViewModel;
        this.f19454i = "AppsEdge.AvailableSubToolbar";
        this.f19455j = gi.k.G(new gf.a(14, this));
        this.f19456k = new Handler(Looper.getMainLooper());
        this.f19464s = System.currentTimeMillis();
        Object systemService = context.getSystemService("input_method");
        gi.k.k(systemService, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager");
        this.f19465t = (InputMethodManager) systemService;
        this.f19467v = new q1(15, this);
    }

    public final void a(LifecycleOwner lifecycleOwner, ViewGroup viewGroup) {
        LinearLayout linearLayout;
        ImageView imageView;
        gi.k.m(lifecycleOwner, "lifecycleOwner");
        Context context = this.f19452e;
        final int i6 = 1;
        mj.c cVar = (mj.c) DataBindingUtil.inflate(LayoutInflater.from(context), R.layout.available_sub_toolbar, viewGroup, true);
        this.f19457l = cVar.f17907l;
        this.f19460o = cVar.f17904i;
        this.f19461p = cVar.f17902e;
        this.f19462q = cVar.f17903h;
        this.f19458m = cVar.f17906k;
        this.f19459n = cVar.f17905j;
        AvailableListViewModel availableListViewModel = this.f19453h;
        cVar.c(availableListViewModel);
        cVar.setLifecycleOwner(lifecycleOwner);
        FrameLayout frameLayout = this.f19461p;
        final int i10 = 0;
        if (frameLayout != null) {
            frameLayout.setOnClickListener(new View.OnClickListener(this) { // from class: oj.h

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ k f19448h;

                {
                    this.f19448h = this;
                }

                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    int i11 = i10;
                    k kVar = this.f19448h;
                    switch (i11) {
                        case 0:
                            gi.k.m(kVar, "this$0");
                            kVar.b();
                            break;
                        default:
                            gi.k.m(kVar, "this$0");
                            AppCompatSpinner appCompatSpinner = kVar.f19459n;
                            if (appCompatSpinner != null) {
                                appCompatSpinner.performClick();
                            }
                            break;
                    }
                }
            });
            boolean z2 = ki.d.f16552a;
            if (zl.b.H()) {
                frameLayout.semSetHoverPopupType(1);
            }
            int i11 = pi.j.f20388e;
            y0.j(frameLayout, zl.b.E(context));
        }
        SearchView searchView = this.f19462q;
        if (searchView != null) {
            searchView.setOnQueryTextListener(new i(this, i10));
            Object obj = n0.g.f17990a;
            searchView.setBackground(o0.b.b(context, R.drawable.settings_search_bg));
            this.f19463r = (EditText) searchView.findViewById(R.id.search_src_text);
            Object systemService = context.getSystemService(OverlayAppsHelper.DATA_SEARCH);
            gi.k.k(systemService, "null cannot be cast to non-null type android.app.SearchManager");
            searchView.setSearchableInfo(((SearchManager) systemService).getSearchableInfo(new ComponentName(context.getPackageName(), "com.samsung.app.honeyspace.edge.appsedge.app.AppsEdgeSettings")));
        }
        EditText editText = this.f19463r;
        if (editText != null) {
            Context context2 = editText.getContext();
            gi.k.l(context2, "context");
            editText.setFilters(new InputFilter[]{new SearchInputFilter(context2)});
            editText.setPrivateImeOptions("disableEmoticonInput=true");
        }
        SearchView searchView2 = this.f19462q;
        if (searchView2 != null && (imageView = (ImageView) searchView2.findViewById(R.id.search_voice_btn)) != null) {
            imageView.setColorFilter(imageView.getContext().getResources().getColor(R.color.settings_search_icon_color, null));
            Context context3 = imageView.getContext();
            ComponentCallbacks2 componentCallbacks2 = context3 instanceof Activity ? (Activity) context3 : null;
            if (componentCallbacks2 == null) {
                throw new IllegalStateException("Invalid Activity".toString());
            }
            androidx.activity.result.d dVarRegisterForActivityResult = ((androidx.activity.result.c) componentCallbacks2).registerForActivityResult(new c.c(), new n0.f(13, this));
            gi.k.l(dVarRegisterForActivityResult, "activity as ActivityResu…allback(it)\n            }");
            this.f19466u = dVarRegisterForActivityResult;
            imageView.setOnClickListener(new v1.d(26, imageView, this));
        }
        String[] stringArray = context.getResources().getStringArray(R.array.settings_spinner_list);
        gi.k.l(stringArray, "context.resources.getStr…ay.settings_spinner_list)");
        j jVar = new j(stringArray, this, context);
        jVar.setDropDownViewResource(R.layout.setting_spinner_dropdown_item);
        AppCompatSpinner appCompatSpinner = this.f19459n;
        if (appCompatSpinner != null) {
            appCompatSpinner.setAdapter((SpinnerAdapter) jVar);
            Drawable background = appCompatSpinner.getBackground();
            if (background != null) {
                background.setTint(appCompatSpinner.getContext().getColor(R.color.title_text_color));
            }
            if (!((OpenThemeDataSource) this.f19455j.getValue()).isDefaultTheme()) {
                appCompatSpinner.setPopupBackgroundDrawable(appCompatSpinner.getContext().getResources().getDrawable(R.drawable.spinner_pop_up_background, null));
            }
        }
        if (((Number) availableListViewModel.f7802v.getValue()).intValue() == 0 && (linearLayout = this.f19458m) != null) {
            linearLayout.setOnClickListener(new View.OnClickListener(this) { // from class: oj.h

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ k f19448h;

                {
                    this.f19448h = this;
                }

                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    int i12 = i6;
                    k kVar = this.f19448h;
                    switch (i12) {
                        case 0:
                            gi.k.m(kVar, "this$0");
                            kVar.b();
                            break;
                        default:
                            gi.k.m(kVar, "this$0");
                            AppCompatSpinner appCompatSpinner2 = kVar.f19459n;
                            if (appCompatSpinner2 != null) {
                                appCompatSpinner2.performClick();
                            }
                            break;
                    }
                }
            });
        }
        if (ModelFeature.Companion.isFoldModel()) {
            boolean z3 = ki.c.f16551a;
            if (ki.b.a()) {
                TextView textView = this.f19460o;
                ViewGroup.LayoutParams layoutParams = textView != null ? textView.getLayoutParams() : null;
                gi.k.k(layoutParams, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
                ((LinearLayout.LayoutParams) layoutParams).setMarginStart(context.getResources().getDimensionPixelSize(R.dimen.settings_spinner_padding_start));
            }
        }
        LinearLayout linearLayout2 = this.f19458m;
        if (linearLayout2 != null) {
            linearLayout2.setVisibility(0);
        }
        AppCompatSpinner appCompatSpinner2 = this.f19459n;
        if (appCompatSpinner2 != null) {
            appCompatSpinner2.setSelection(0);
        }
    }

    public final void b() {
        AvailableListViewModel availableListViewModel = this.f19453h;
        availableListViewModel.getClass();
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(availableListViewModel), null, null, new pj.f(availableListViewModel, null), 3, null);
        SearchView searchView = this.f19462q;
        if (searchView != null) {
            searchView.setIconified(false);
            searchView.setFocusable(1);
            if (searchView.getResources().getConfiguration().hardKeyboardHidden == 1) {
                searchView.requestFocusFromTouch();
            }
        }
        EditText editText = this.f19463r;
        if (editText != null) {
            editText.setText("");
            editText.setSelection(0);
        }
        this.f19465t.showSoftInput(this.f19463r, 0);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f19454i;
    }
}
