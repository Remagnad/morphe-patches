package androidx.appcompat.widget;

import android.app.PendingIntent;
import android.app.SearchableInfo;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.database.Cursor;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Parcelable;
import android.text.Editable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import android.view.inputmethod.InputMethodManager;
import android.widget.ImageView;
import android.widget.TextView;
import com.android.systemui.unfold.compat.ScreenSizeFoldProviderKt;
import com.google.api.client.googleapis.media.MediaHttpDownloader;
import com.honeyspace.transition.data.AppTransitionParams;
import com.sec.android.app.launcher.R;
import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public class SearchView extends q1 implements j.d {

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public static final /* synthetic */ int f821r0 = 0;
    public final ImageView A;
    public final ImageView B;
    public final ImageView C;
    public final ImageView D;
    public final View E;
    public c3 F;
    public final Rect G;
    public final Rect H;
    public final int[] I;
    public final int[] J;
    public final ImageView K;
    public final int L;
    public final int M;
    public final Intent N;
    public final Intent O;
    public final CharSequence P;
    public v2 Q;
    public View.OnFocusChangeListener R;
    public View.OnClickListener S;
    public boolean T;
    public boolean U;
    public d1.b V;
    public boolean W;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public CharSequence f822a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public boolean f823b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public boolean f824c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public int f825d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public boolean f826e0;
    public String f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public CharSequence f827g0;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public boolean f828h0;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public int f829i0;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public final Typeface f830j0;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public SearchableInfo f831k0;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public Bundle f832l0;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public final InputMethodManager f833m0;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public final Context f834n0;

    /* JADX INFO: renamed from: o0, reason: collision with root package name */
    public final m2 f835o0;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public final m2 f836p0;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public final WeakHashMap f837q0;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final SearchAutoComplete f838v;
    public final View w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final View f839x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final View f840y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final ImageView f841z;

    public static class SearchAutoComplete extends r {

        /* JADX INFO: renamed from: j, reason: collision with root package name */
        public int f842j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public SearchView f843k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public boolean f844l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public final a3 f845m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public boolean f846n;

        public SearchAutoComplete(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
            this.f845m = new a3(this);
            this.f842j = getThreshold();
        }

        private int getSearchViewTextMinWidthDp() {
            Configuration configuration = getResources().getConfiguration();
            int i6 = configuration.screenWidthDp;
            int i10 = configuration.screenHeightDp;
            if (i6 >= 960 && i10 >= 720 && configuration.orientation == 2) {
                return 256;
            }
            if (i6 < 600) {
                return (i6 < 640 || i10 < 480) ? 160 : 192;
            }
            return 192;
        }

        public final void a() {
            t2.b(this, 1);
            if (getFilter() == null || !enoughToFilter()) {
                return;
            }
            showDropDown();
        }

        @Override // android.widget.AutoCompleteTextView
        public final boolean enoughToFilter() {
            return this.f842j <= 0 || super.enoughToFilter();
        }

        @Override // androidx.appcompat.widget.r, android.widget.TextView, android.view.View
        public final InputConnection onCreateInputConnection(EditorInfo editorInfo) {
            InputConnection inputConnectionOnCreateInputConnection = super.onCreateInputConnection(editorInfo);
            if (this.f844l) {
                a3 a3Var = this.f845m;
                removeCallbacks(a3Var);
                post(a3Var);
            }
            return inputConnectionOnCreateInputConnection;
        }

        @Override // android.view.View
        public final void onFinishInflate() {
            super.onFinishInflate();
            setMinWidth((int) TypedValue.applyDimension(1, getSearchViewTextMinWidthDp(), getResources().getDisplayMetrics()));
        }

        @Override // android.widget.AutoCompleteTextView, android.widget.TextView, android.view.View
        public final void onFocusChanged(boolean z2, int i6, Rect rect) {
            super.onFocusChanged(z2, i6, rect);
            SearchView searchView = this.f843k;
            searchView.A(searchView.U);
            searchView.post(searchView.f835o0);
            SearchAutoComplete searchAutoComplete = searchView.f838v;
            if (searchAutoComplete.hasFocus()) {
                t2.a(searchAutoComplete);
            }
        }

        @Override // android.widget.AutoCompleteTextView, android.widget.TextView, android.view.View
        public final boolean onKeyPreIme(int i6, KeyEvent keyEvent) {
            return super.onKeyPreIme(i6, keyEvent);
        }

        @Override // android.widget.TextView
        public final boolean onPrivateIMECommand(String str, Bundle bundle) {
            return super.onPrivateIMECommand(str, bundle);
        }

        @Override // android.widget.AutoCompleteTextView, android.widget.TextView, android.view.View
        public final void onWindowFocusChanged(boolean z2) {
            super.onWindowFocusChanged(z2);
            if (z2 && this.f843k.hasFocus() && getVisibility() == 0) {
                this.f844l = true;
                Context context = getContext();
                int i6 = SearchView.f821r0;
                if (context.getResources().getConfiguration().orientation == 2) {
                    a();
                }
            }
        }

        @Override // android.widget.AutoCompleteTextView
        public final void performCompletion() {
        }

        @Override // android.widget.AutoCompleteTextView
        public final void replaceText(CharSequence charSequence) {
        }

        public void setImeVisibility(boolean z2) {
            InputMethodManager inputMethodManager = (InputMethodManager) getContext().getSystemService("input_method");
            a3 a3Var = this.f845m;
            if (!z2) {
                this.f844l = false;
                removeCallbacks(a3Var);
                inputMethodManager.hideSoftInputFromWindow(getWindowToken(), 0);
            } else {
                if (!inputMethodManager.isActive(this)) {
                    this.f844l = true;
                    return;
                }
                this.f844l = false;
                removeCallbacks(a3Var);
                inputMethodManager.showSoftInput(this, 0);
            }
        }

        public void setNotCallShowSoftInput(boolean z2) {
            this.f846n = z2;
        }

        public void setSearchView(SearchView searchView) {
            this.f843k = searchView;
        }

        @Override // android.widget.AutoCompleteTextView
        public void setThreshold(int i6) {
            super.setThreshold(i6);
            this.f842j = i6;
        }
    }

    public SearchView(Context context) {
        this(context, null);
    }

    private int getPreferredHeight() {
        return getContext().getResources().getDimensionPixelSize(R.dimen.sesl_search_view_preferred_height);
    }

    private int getPreferredWidth() {
        return getContext().getResources().getDimensionPixelSize(R.dimen.sesl_search_view_preferred_width);
    }

    private void setQuery(CharSequence charSequence) {
        SearchAutoComplete searchAutoComplete = this.f838v;
        searchAutoComplete.setText(charSequence);
        searchAutoComplete.setSelection(TextUtils.isEmpty(charSequence) ? 0 : charSequence.length());
    }

    public final void A(boolean z2) {
        this.U = z2;
        int i6 = 0;
        int i10 = z2 ? 0 : 8;
        boolean z3 = !TextUtils.isEmpty(this.f838v.getText());
        this.f841z.setVisibility(i10);
        z(z3);
        this.w.setVisibility(z2 ? 8 : 0);
        this.K.setVisibility(8);
        v();
        boolean z9 = !z3;
        if (this.f826e0 && !this.U && z9) {
            this.A.setVisibility(8);
        } else {
            i6 = 8;
        }
        this.C.setVisibility(i6);
        y();
    }

    @Override // j.d
    public final void b() {
        if (this.f828h0) {
            return;
        }
        this.f828h0 = true;
        SearchAutoComplete searchAutoComplete = this.f838v;
        int imeOptions = searchAutoComplete.getImeOptions();
        this.f829i0 = imeOptions;
        searchAutoComplete.setImeOptions(imeOptions | MediaHttpDownloader.MAXIMUM_CHUNK_SIZE);
        searchAutoComplete.setText("");
        setIconified(false);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void clearFocus() {
        this.f824c0 = true;
        super.clearFocus();
        SearchAutoComplete searchAutoComplete = this.f838v;
        searchAutoComplete.clearFocus();
        searchAutoComplete.setImeVisibility(false);
        this.f824c0 = false;
    }

    @Override // j.d
    public final void e() {
        u("", false);
        clearFocus();
        A(true);
        this.f838v.setImeOptions(this.f829i0);
        this.f828h0 = false;
    }

    public int getImeOptions() {
        return this.f838v.getImeOptions();
    }

    public int getInputType() {
        return this.f838v.getInputType();
    }

    public int getMaxWidth() {
        return this.f825d0;
    }

    public CharSequence getQuery() {
        return this.f838v.getText();
    }

    public CharSequence getQueryHint() {
        CharSequence charSequence = this.f822a0;
        if (charSequence != null) {
            return charSequence;
        }
        SearchableInfo searchableInfo = this.f831k0;
        return (searchableInfo == null || searchableInfo.getHintId() == 0) ? this.P : getContext().getText(this.f831k0.getHintId());
    }

    public int getSuggestionCommitIconResId() {
        return this.M;
    }

    public int getSuggestionRowLayout() {
        return this.L;
    }

    public d1.b getSuggestionsAdapter() {
        return this.V;
    }

    public final Intent l(String str, Uri uri, String str2, String str3) {
        Intent intent = new Intent(str);
        intent.addFlags(268435456);
        if (uri != null) {
            intent.setData(uri);
        }
        intent.putExtra("user_query", this.f827g0);
        if (str3 != null) {
            intent.putExtra("query", str3);
        }
        if (str2 != null) {
            intent.putExtra("intent_extra_data_key", str2);
        }
        Bundle bundle = this.f832l0;
        if (bundle != null) {
            intent.putExtra("app_data", bundle);
        }
        intent.setComponent(this.f831k0.getSearchActivity());
        return intent;
    }

    public final Intent m(Intent intent, SearchableInfo searchableInfo) {
        ComponentName searchActivity = searchableInfo.getSearchActivity();
        Intent intent2 = new Intent("android.intent.action.SEARCH");
        intent2.setComponent(searchActivity);
        PendingIntent activity = PendingIntent.getActivity(getContext(), 0, intent2, 1107296256);
        Bundle bundle = new Bundle();
        Bundle bundle2 = this.f832l0;
        if (bundle2 != null) {
            bundle.putParcelable("app_data", bundle2);
        }
        Intent intent3 = new Intent(intent);
        Resources resources = getResources();
        String string = searchableInfo.getVoiceLanguageModeId() != 0 ? resources.getString(searchableInfo.getVoiceLanguageModeId()) : "free_form";
        String string2 = searchableInfo.getVoicePromptTextId() != 0 ? resources.getString(searchableInfo.getVoicePromptTextId()) : null;
        String string3 = searchableInfo.getVoiceLanguageId() != 0 ? resources.getString(searchableInfo.getVoiceLanguageId()) : null;
        int voiceMaxResults = searchableInfo.getVoiceMaxResults() != 0 ? searchableInfo.getVoiceMaxResults() : 1;
        intent3.putExtra("android.speech.extra.LANGUAGE_MODEL", string);
        intent3.putExtra("android.speech.extra.PROMPT", string2);
        intent3.putExtra("android.speech.extra.LANGUAGE", string3);
        intent3.putExtra("android.speech.extra.MAX_RESULTS", voiceMaxResults);
        intent3.putExtra("calling_package", searchActivity != null ? searchActivity.flattenToShortString() : null);
        intent3.putExtra("android.speech.extra.RESULTS_PENDINGINTENT", activity);
        intent3.putExtra("android.speech.extra.RESULTS_PENDINGINTENT_BUNDLE", bundle);
        return intent3;
    }

    public final void n() {
        SearchAutoComplete searchAutoComplete = this.f838v;
        if (TextUtils.isEmpty(searchAutoComplete.getText())) {
            if (this.T) {
                clearFocus();
                A(true);
                return;
            }
            return;
        }
        searchAutoComplete.setText("");
        searchAutoComplete.requestFocus();
        searchAutoComplete.announceForAccessibility(getResources().getString(R.string.sesl_searchview_description_clear_field));
        if (xn.s.O(this.f833m0) != 0) {
            searchAutoComplete.setImeVisibility(false);
        } else {
            searchAutoComplete.setImeVisibility(true);
        }
    }

    public final void o(int i6) {
        int position;
        String strH;
        Cursor cursor = this.V.f8263i;
        if (cursor != null && cursor.moveToPosition(i6)) {
            Intent intentL = null;
            try {
                int i10 = c4.E;
                String strH2 = c4.h(cursor, cursor.getColumnIndex("suggest_intent_action"));
                if (strH2 == null) {
                    strH2 = this.f831k0.getSuggestIntentAction();
                }
                if (strH2 == null) {
                    strH2 = "android.intent.action.SEARCH";
                }
                String strH3 = c4.h(cursor, cursor.getColumnIndex("suggest_intent_data"));
                if (strH3 == null) {
                    strH3 = this.f831k0.getSuggestIntentData();
                }
                if (strH3 != null && (strH = c4.h(cursor, cursor.getColumnIndex("suggest_intent_data_id"))) != null) {
                    strH3 = strH3 + "/" + Uri.encode(strH);
                }
                intentL = l(strH2, strH3 == null ? null : Uri.parse(strH3), c4.h(cursor, cursor.getColumnIndex("suggest_intent_extra_data")), c4.h(cursor, cursor.getColumnIndex("suggest_intent_query")));
            } catch (RuntimeException e3) {
                try {
                    position = cursor.getPosition();
                } catch (RuntimeException unused) {
                    position = -1;
                }
                Log.w("SearchView", "Search suggestions cursor at row " + position + " returned exception.", e3);
            }
            if (intentL != null) {
                try {
                    getContext().startActivity(intentL);
                } catch (RuntimeException e10) {
                    Log.e("SearchView", "Failed launch activity: " + intentL, e10);
                }
            }
        }
        SearchAutoComplete searchAutoComplete = this.f838v;
        searchAutoComplete.setImeVisibility(false);
        searchAutoComplete.dismissDropDown();
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        t();
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        removeCallbacks(this.f835o0);
        post(this.f836p0);
        super.onDetachedFromWindow();
    }

    @Override // androidx.appcompat.widget.q1, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        super.onLayout(z2, i6, i10, i11, i12);
        if (z2) {
            SearchAutoComplete searchAutoComplete = this.f838v;
            int[] iArr = this.I;
            searchAutoComplete.getLocationInWindow(iArr);
            int[] iArr2 = this.J;
            getLocationInWindow(iArr2);
            int i13 = iArr[1] - iArr2[1];
            int i14 = iArr[0] - iArr2[0];
            int width = searchAutoComplete.getWidth() + i14;
            int height = searchAutoComplete.getHeight() + i13;
            Rect rect = this.G;
            rect.set(i14, i13, width, height);
            int i15 = rect.left;
            int i16 = rect.right;
            int i17 = i12 - i10;
            Rect rect2 = this.H;
            rect2.set(i15, 0, i16, i17);
            c3 c3Var = this.F;
            if (c3Var == null) {
                c3 c3Var2 = new c3(rect2, rect, searchAutoComplete);
                this.F = c3Var2;
                setTouchDelegate(c3Var2);
            } else {
                c3Var.f993b.set(rect2);
                Rect rect3 = c3Var.f995d;
                rect3.set(rect2);
                int i18 = -c3Var.f996e;
                rect3.inset(i18, i18);
                c3Var.f994c.set(rect);
            }
        }
    }

    @Override // androidx.appcompat.widget.q1, android.view.View
    public void onMeasure(int i6, int i10) {
        int i11;
        if (this.U) {
            super.onMeasure(i6, i10);
            return;
        }
        int mode = View.MeasureSpec.getMode(i6);
        int size = View.MeasureSpec.getSize(i6);
        if (mode == Integer.MIN_VALUE) {
            int i12 = this.f825d0;
            if (i12 > 0) {
                size = Math.min(i12, size);
            }
        } else if (mode == 0) {
            size = this.f825d0;
            if (size <= 0) {
                size = getPreferredWidth();
            }
        } else if (mode == 1073741824 && (i11 = this.f825d0) > 0) {
            size = Math.min(i11, size);
        }
        int mode2 = View.MeasureSpec.getMode(i10);
        int size2 = View.MeasureSpec.getSize(i10);
        if (mode2 == Integer.MIN_VALUE) {
            size2 = Math.min(getPreferredHeight(), size2);
        } else if (mode2 == 0) {
            size2 = getPreferredHeight();
        }
        super.onMeasure(View.MeasureSpec.makeMeasureSpec(size, 1073741824), View.MeasureSpec.makeMeasureSpec(size2, 1073741824));
    }

    @Override // android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        if (!(parcelable instanceof z2)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        z2 z2Var = (z2) parcelable;
        super.onRestoreInstanceState(z2Var.f10140e);
        A(z2Var.f1387i);
        requestLayout();
    }

    @Override // android.view.View
    public final Parcelable onSaveInstanceState() {
        z2 z2Var = new z2(super.onSaveInstanceState());
        z2Var.f1387i = this.U;
        return z2Var;
    }

    @Override // android.view.View
    public final void onWindowFocusChanged(boolean z2) {
        super.onWindowFocusChanged(z2);
        if (xn.s.O(this.f833m0) != 0) {
            return;
        }
        post(this.f835o0);
    }

    public final void p(int i6) {
        Editable text = this.f838v.getText();
        Cursor cursor = this.V.f8263i;
        if (cursor == null) {
            return;
        }
        if (!cursor.moveToPosition(i6)) {
            setQuery(text);
            return;
        }
        String strC = this.V.c(cursor);
        if (strC != null) {
            setQuery(strC);
        } else {
            setQuery(text);
        }
    }

    @Override // android.view.View
    public final boolean performLongClick() {
        return super.performLongClick();
    }

    public final void q(CharSequence charSequence) {
        setQuery(charSequence);
    }

    public final void r() {
        A(false);
        SearchAutoComplete searchAutoComplete = this.f838v;
        searchAutoComplete.requestFocus();
        if (xn.s.O(this.f833m0) != 0) {
            searchAutoComplete.setImeVisibility(false);
        } else {
            searchAutoComplete.setImeVisibility(true);
        }
        View.OnClickListener onClickListener = this.S;
        if (onClickListener != null) {
            onClickListener.onClick(this);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean requestFocus(int i6, Rect rect) {
        if (this.f824c0 || !isFocusable()) {
            return false;
        }
        if (this.U) {
            return super.requestFocus(i6, rect);
        }
        boolean zRequestFocus = this.f838v.requestFocus(i6, rect);
        if (zRequestFocus) {
            A(false);
        }
        return zRequestFocus;
    }

    public final void s() {
        SearchAutoComplete searchAutoComplete = this.f838v;
        Editable text = searchAutoComplete.getText();
        if (text == null || TextUtils.getTrimmedLength(text) <= 0) {
            return;
        }
        v2 v2Var = this.Q;
        if (v2Var == null || !v2Var.onQueryTextSubmit(text.toString())) {
            if (this.f831k0 != null) {
                getContext().startActivity(l("android.intent.action.SEARCH", null, null, text.toString()));
            }
            searchAutoComplete.setImeVisibility(false);
            searchAutoComplete.dismissDropDown();
        }
    }

    public void setAppSearchData(Bundle bundle) {
        this.f832l0 = bundle;
    }

    @Override // android.view.View
    public void setBackground(Drawable drawable) {
        View view = this.f839x;
        if (view != null) {
            WeakHashMap weakHashMap = y0.y0.f25901a;
            y0.k0.q(view, drawable);
        }
    }

    @Override // android.view.View
    public void setBackgroundResource(int i6) {
        View view = this.f839x;
        if (view != null) {
            Drawable drawable = getContext().getResources().getDrawable(i6);
            WeakHashMap weakHashMap = y0.y0.f25901a;
            y0.k0.q(view, drawable);
        }
    }

    @Override // android.view.View
    public void setElevation(float f10) {
        View view = this.f839x;
        if (view != null) {
            WeakHashMap weakHashMap = y0.y0.f25901a;
            y0.q0.s(view, f10);
        }
    }

    public void setIconified(boolean z2) {
        if (z2) {
            n();
        } else {
            r();
        }
    }

    public void setIconifiedByDefault(boolean z2) {
        if (this.T == z2) {
            return;
        }
        this.T = z2;
        A(z2);
        x();
    }

    public void setImeOptions(int i6) {
        this.f838v.setImeOptions(i6);
    }

    public void setInputType(int i6) {
        this.f838v.setInputType(i6);
    }

    public void setMaxWidth(int i6) {
        this.f825d0 = i6;
        requestLayout();
    }

    public void setOnCloseListener(u2 u2Var) {
    }

    public void setOnQueryTextFocusChangeListener(View.OnFocusChangeListener onFocusChangeListener) {
        this.R = onFocusChangeListener;
    }

    public void setOnQueryTextListener(v2 v2Var) {
        this.Q = v2Var;
    }

    public void setOnSearchClickListener(View.OnClickListener onClickListener) {
        this.S = onClickListener;
    }

    public void setOnSuggestionListener(w2 w2Var) {
    }

    public void setQueryHint(CharSequence charSequence) {
        this.f822a0 = charSequence;
        x();
    }

    public void setQueryRefinementEnabled(boolean z2) {
        this.f823b0 = z2;
        d1.b bVar = this.V;
        if (bVar instanceof c4) {
            ((c4) bVar).f1006v = z2 ? 2 : 1;
        }
    }

    /* JADX WARN: Code duplicated, block: B:34:0x0095  */
    public void setSearchableInfo(SearchableInfo searchableInfo) {
        boolean z2;
        this.f831k0 = searchableInfo;
        Intent intent = null;
        if (searchableInfo != null) {
            int suggestThreshold = searchableInfo.getSuggestThreshold();
            SearchAutoComplete searchAutoComplete = this.f838v;
            searchAutoComplete.setThreshold(suggestThreshold);
            searchAutoComplete.setImeOptions(this.f831k0.getImeOptions());
            int inputType = this.f831k0.getInputType();
            if ((inputType & 15) == 1) {
                inputType &= -65537;
                if (this.f831k0.getSuggestAuthority() != null) {
                    inputType |= AppTransitionParams.TransitionParams.FLAG_WIDGET;
                }
            }
            searchAutoComplete.setInputType(inputType);
            d1.b bVar = this.V;
            if (bVar != null) {
                bVar.b(null);
            }
            if (this.f831k0.getSuggestAuthority() != null) {
                c4 c4Var = new c4(getContext(), this, this.f831k0, this.f837q0);
                this.V = c4Var;
                searchAutoComplete.setAdapter(c4Var);
                ((c4) this.V).f1006v = this.f823b0 ? 2 : 1;
            }
            x();
        }
        SearchableInfo searchableInfo2 = this.f831k0;
        if (searchableInfo2 != null && searchableInfo2.getVoiceSearchEnabled()) {
            if (this.f831k0.getVoiceSearchLaunchWebSearch()) {
                intent = this.N;
            } else if (this.f831k0.getVoiceSearchLaunchRecognizer()) {
                intent = this.O;
            }
            z2 = (intent == null || getContext().getPackageManager().resolveActivity(intent, AppTransitionParams.TransitionParams.FLAG_WIDGET) == null) ? false : true;
        }
        this.f826e0 = z2;
        A(this.U);
    }

    public void setSubmitButtonEnabled(boolean z2) {
        this.W = z2;
        A(this.U);
    }

    public void setSuggestionsAdapter(d1.b bVar) {
        this.V = bVar;
        this.f838v.setAdapter(bVar);
    }

    public final void t() {
        float f10 = getContext().getResources().getConfiguration().fontScale;
        int dimensionPixelSize = getContext().getResources().getDimensionPixelSize(R.dimen.sesl_search_view_search_text_size);
        SearchAutoComplete searchAutoComplete = this.f838v;
        if (f10 > 1.3f) {
            searchAutoComplete.setTextSize(0, (dimensionPixelSize / f10) * 1.3f);
        } else {
            searchAutoComplete.setTextSize(0, dimensionPixelSize);
        }
    }

    public final void u(String str, boolean z2) {
        SearchAutoComplete searchAutoComplete = this.f838v;
        searchAutoComplete.setText(str);
        if (str != null) {
            searchAutoComplete.setSelection(searchAutoComplete.length());
            this.f827g0 = str;
        }
        if (!z2 || TextUtils.isEmpty(str)) {
            return;
        }
        s();
    }

    public final void v() {
        boolean z2 = !TextUtils.isEmpty(this.f838v.getText());
        int i6 = z2 ? 0 : 8;
        ImageView imageView = this.B;
        imageView.setVisibility(i6);
        Drawable drawable = imageView.getDrawable();
        if (drawable != null) {
            drawable.setState(z2 ? ViewGroup.ENABLED_STATE_SET : ViewGroup.EMPTY_STATE_SET);
        }
    }

    public final void w() {
        int[] iArr = this.f838v.hasFocus() ? ViewGroup.FOCUSED_STATE_SET : ViewGroup.EMPTY_STATE_SET;
        Drawable background = this.f839x.getBackground();
        if (background != null) {
            background.setState(iArr);
        }
        Drawable background2 = this.f840y.getBackground();
        if (background2 != null) {
            background2.setState(iArr);
        }
        invalidate();
    }

    public final void x() {
        CharSequence queryHint = getQueryHint();
        if (queryHint == null) {
            queryHint = "";
        }
        this.f838v.setHint(queryHint);
    }

    public final void y() {
        int i6 = 0;
        if (!((this.W || this.f826e0) && !this.U) || (this.A.getVisibility() != 0 && this.C.getVisibility() != 0)) {
            i6 = 8;
        }
        this.f840y.setVisibility(i6);
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0021  */
    public final void z(boolean z2) {
        int i6;
        boolean z3 = this.W;
        if (z3) {
            i6 = 0;
            if (!((z3 || this.f826e0) && !this.U) || !hasFocus() || (!z2 && this.f826e0)) {
                i6 = 8;
            }
        } else {
            i6 = 8;
        }
        this.A.setVisibility(i6);
    }

    public SearchView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, R.attr.searchViewStyle);
    }

    public SearchView(Context context, AttributeSet attributeSet, int i6) {
        char c3;
        int[] iArr;
        super(context, attributeSet, i6);
        this.G = new Rect();
        this.H = new Rect();
        this.I = new int[2];
        this.J = new int[2];
        int i10 = 0;
        this.f835o0 = new m2(this, i10);
        int i11 = 1;
        this.f836p0 = new m2(this, i11);
        this.f837q0 = new WeakHashMap();
        p2 p2Var = new p2(this);
        q2 q2Var = new q2(this);
        r2 r2Var = new r2(this);
        s2 s2Var = new s2(this, i10);
        s1 s1Var = new s1(i11, this);
        l2 l2Var = new l2(this, 0);
        int[] iArr2 = d.a.f8226v;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, iArr2, i6, 0);
        x2 x2Var = new x2(context, typedArrayObtainStyledAttributes);
        WeakHashMap weakHashMap = y0.y0.f25901a;
        y0.v0.c(this, context, iArr2, attributeSet, typedArrayObtainStyledAttributes, i6, 0);
        LayoutInflater.from(context).inflate(x2Var.i(9, R.layout.sesl_search_view), (ViewGroup) this, true);
        this.f834n0 = context;
        SearchAutoComplete searchAutoComplete = (SearchAutoComplete) findViewById(R.id.search_src_text);
        this.f838v = searchAutoComplete;
        searchAutoComplete.setSearchView(this);
        this.w = findViewById(R.id.search_edit_frame);
        View viewFindViewById = findViewById(R.id.search_plate);
        this.f839x = viewFindViewById;
        View viewFindViewById2 = findViewById(R.id.submit_area);
        this.f840y = viewFindViewById2;
        ImageView imageView = (ImageView) findViewById(R.id.search_button);
        this.f841z = imageView;
        ImageView imageView2 = (ImageView) findViewById(R.id.search_go_btn);
        this.A = imageView2;
        ImageView imageView3 = (ImageView) findViewById(R.id.search_close_btn);
        this.B = imageView3;
        ImageView imageView4 = (ImageView) findViewById(R.id.search_voice_btn);
        this.C = imageView4;
        ImageView imageView5 = (ImageView) findViewById(R.id.search_more_btn);
        ImageView imageView6 = (ImageView) findViewById(R.id.search_back_btn);
        this.D = imageView6;
        ImageView imageView7 = (ImageView) findViewById(R.id.search_mag_icon);
        this.K = imageView7;
        y0.k0.q(viewFindViewById, x2Var.e(10));
        y0.k0.q(viewFindViewById2, x2Var.e(14));
        x2Var.i(13, 0);
        imageView.setImageDrawable(x2Var.e(13));
        imageView2.setImageDrawable(x2Var.e(7));
        imageView3.setImageDrawable(x2Var.e(4));
        imageView4.setImageDrawable(x2Var.e(16));
        imageView7.setImageDrawable(x2Var.e(13));
        x2Var.e(12);
        t4.a(imageView, imageView.getContentDescription());
        t4.a(imageView3, imageView3.getContentDescription());
        t4.a(imageView2, imageView2.getContentDescription());
        t4.a(imageView4, imageView4.getContentDescription());
        t4.a(imageView5, imageView5.getContentDescription());
        t4.a(imageView6, imageView6.getContentDescription());
        this.L = x2Var.i(15, R.layout.sesl_search_dropdown_item_icons_2line);
        this.M = x2Var.i(5, 0);
        imageView.setOnClickListener(p2Var);
        imageView3.setOnClickListener(p2Var);
        imageView2.setOnClickListener(p2Var);
        imageView4.setOnClickListener(p2Var);
        searchAutoComplete.setOnClickListener(p2Var);
        searchAutoComplete.addTextChangedListener(l2Var);
        searchAutoComplete.setOnEditorActionListener(r2Var);
        searchAutoComplete.setOnItemClickListener(s2Var);
        searchAutoComplete.setOnItemSelectedListener(s1Var);
        searchAutoComplete.setOnKeyListener(q2Var);
        searchAutoComplete.setOnFocusChangeListener(new n2(this));
        setIconifiedByDefault(x2Var.a(8, true));
        int iD = x2Var.d(1, -1);
        if (iD != -1) {
            setMaxWidth(iD);
        }
        this.P = x2Var.k(6);
        this.f822a0 = x2Var.k(11);
        int iH = x2Var.h(3, -1);
        if (iH != -1) {
            setImeOptions(iH);
        }
        int iH2 = x2Var.h(2, -1);
        if (iH2 != -1) {
            setInputType(iH2);
        }
        setFocusable(x2Var.a(0, true));
        imageView7.setImageDrawable(x2Var.e(13));
        imageView.setImageDrawable(x2Var.e(13));
        Resources resources = context.getResources();
        if (Build.VERSION.SDK_INT >= 34) {
            this.f830j0 = Typeface.create(Typeface.create("sec", 0), ScreenSizeFoldProviderKt.INNER_SCREEN_SMALLEST_SCREEN_WIDTH_THRESHOLD_DP, false);
        } else {
            this.f830j0 = Typeface.create(resources.getString(R.string.sesl_font_family_regular), 1);
        }
        searchAutoComplete.setTypeface(this.f830j0);
        char c7 = viewFindViewById.getBackground() != null ? (char) 1 : (char) 0;
        if (k9.a.a0(context)) {
            c3 = 2;
            iArr = new int[]{1, 2};
        } else {
            c3 = 2;
            iArr = new int[]{3, 4};
        }
        int i12 = iArr[c7 ^ 1];
        ImageView[] imageViewArr = new ImageView[5];
        imageViewArr[0] = imageView2;
        imageViewArr[1] = imageView3;
        imageViewArr[c3] = imageView4;
        imageViewArr[3] = imageView5;
        imageViewArr[4] = imageView;
        List listAsList = Arrays.asList(imageViewArr);
        if (i12 != 0) {
            Log.d("SearchView", "[SeslSearchViewStyle] apply ".concat(b3.h(i12)));
            searchAutoComplete.setTextColor(resources.getColor(b3.c(i12)));
            searchAutoComplete.setHintTextColor(resources.getColor(b3.a(i12)));
            Iterator it = listAsList.iterator();
            while (it.hasNext()) {
                ((ImageView) it.next()).setColorFilter(resources.getColor(b3.b(i12)));
            }
            x2Var.n();
            Intent intent = new Intent("android.speech.action.WEB_SEARCH");
            this.N = intent;
            intent.addFlags(268435456);
            intent.putExtra("android.speech.extra.LANGUAGE_MODEL", "web_search");
            Intent intent2 = new Intent("android.speech.action.RECOGNIZE_SPEECH");
            this.O = intent2;
            intent2.addFlags(268435456);
            new Intent("samsung.honeyboard.honeyvoice.action.RECOGNIZE_SPEECH").addFlags(268435456);
            View viewFindViewById3 = findViewById(this.f838v.getDropDownAnchor());
            this.E = viewFindViewById3;
            if (viewFindViewById3 != null) {
                viewFindViewById3.addOnLayoutChangeListener(new o2(0, this));
            }
            A(this.T);
            x();
            this.f833m0 = (InputMethodManager) getContext().getSystemService("input_method");
            Method methodC = k9.c.C(TextView.class, "hidden_SEM_AUTOFILL_ID", new Class[0]);
            Object objM0 = methodC != null ? k9.c.m0(null, methodC, new Object[0]) : null;
            int iIntValue = objM0 instanceof Integer ? ((Integer) objM0).intValue() : 0;
            if (iIntValue != 0) {
                SearchAutoComplete searchAutoComplete2 = this.f838v;
                Method methodC2 = k9.c.C(TextView.class, "hidden_semSetActionModeMenuItemEnabled", Integer.TYPE, Boolean.TYPE);
                if (methodC2 != null) {
                    k9.c.m0(searchAutoComplete2, methodC2, Integer.valueOf(iIntValue), Boolean.FALSE);
                }
            }
            t();
            return;
        }
        throw null;
    }
}
