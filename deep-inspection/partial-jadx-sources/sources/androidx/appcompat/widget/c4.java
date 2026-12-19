package androidx.appcompat.widget;

import android.R;
import android.app.SearchableInfo;
import android.content.ComponentName;
import android.content.Context;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.database.Cursor;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Bundle;
import android.text.SpannableString;
import android.text.SpannableStringBuilder;
import android.text.TextUtils;
import android.text.style.ForegroundColorSpan;
import android.text.style.TextAppearanceSpan;
import android.util.Log;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.util.List;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class c4 extends d1.b implements View.OnClickListener {
    public static final /* synthetic */ int E = 0;
    public int A;
    public int B;
    public int C;
    public final int D;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f998n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f999o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final LayoutInflater f1000p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final SearchView f1001q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final SearchableInfo f1002r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final Context f1003s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final WeakHashMap f1004t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final int f1005u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f1006v;
    public ColorStateList w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f1007x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f1008y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f1009z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c4(Context context, SearchView searchView, SearchableInfo searchableInfo, WeakHashMap weakHashMap) {
        super(context);
        int suggestionRowLayout = searchView.getSuggestionRowLayout();
        this.f999o = suggestionRowLayout;
        this.f998n = suggestionRowLayout;
        this.f1000p = (LayoutInflater) context.getSystemService("layout_inflater");
        this.f1006v = 1;
        this.f1007x = -1;
        this.f1008y = -1;
        this.f1009z = -1;
        this.A = -1;
        this.B = -1;
        this.C = -1;
        this.D = -16736050;
        this.f1001q = searchView;
        this.f1002r = searchableInfo;
        this.f1005u = searchView.getSuggestionCommitIconResId();
        this.f1003s = context;
        this.f1004t = weakHashMap;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(new TypedValue().data, new int[]{R.attr.colorPrimaryDark});
        this.D = typedArrayObtainStyledAttributes.getColor(0, -16736050);
        typedArrayObtainStyledAttributes.recycle();
    }

    public static String h(Cursor cursor, int i6) {
        if (i6 == -1) {
            return null;
        }
        try {
            return cursor.getString(i6);
        } catch (Exception e3) {
            Log.e("SuggestionsAdapter", "unexpected error retrieving valid column from cursor, did the remote process die?", e3);
            return null;
        }
    }

    public static void i(TextView textView, CharSequence charSequence) {
        textView.setText(charSequence);
        if (TextUtils.isEmpty(charSequence)) {
            textView.setVisibility(8);
        } else {
            textView.setVisibility(0);
        }
    }

    /* JADX WARN: Code duplicated, block: B:57:0x018d  */
    /* JADX WARN: Code duplicated, block: B:59:0x0190  */
    /* JADX WARN: Code duplicated, block: B:60:0x0194 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:61:0x0196  */
    /* JADX WARN: Code duplicated, block: B:62:0x019a  */
    @Override // d1.b
    public final void a(View view, Cursor cursor) throws FileNotFoundException {
        int i6;
        Drawable drawableF;
        Drawable drawable;
        boolean z2;
        boolean z3;
        CharSequence charSequenceH;
        int iIndexOf;
        int i10;
        int iIndexOf2;
        int length;
        SpannableStringBuilder spannableStringBuilder;
        int iIndexOf3;
        SpannableStringBuilder spannableStringBuilder2;
        b4 b4Var = (b4) view.getTag();
        String string = this.f1001q.getQuery().toString();
        int length2 = string.length();
        int i11 = this.C;
        int i12 = i11 != -1 ? cursor.getInt(i11) : 0;
        TextView textView = b4Var.f981a;
        int i13 = this.D;
        if (textView != null) {
            String strH = h(cursor, this.f1007x);
            if (strH != null) {
                if (length2 == 0) {
                    iIndexOf3 = -1;
                } else {
                    char[] cArrB0 = k9.c.B0(textView.getPaint(), strH, string.toCharArray());
                    if (cArrB0 != null) {
                        String str = new String(cArrB0);
                        iIndexOf3 = strH.toLowerCase().indexOf(str.toLowerCase());
                        length2 = str.length();
                    } else {
                        iIndexOf3 = strH.toLowerCase().indexOf(string.toLowerCase());
                    }
                }
                Log.d("SuggestionsAdapter", " queryIndex = " + iIndexOf3 + "\nqueryLength = " + length2);
                if (iIndexOf3 == -1 || length2 <= 0) {
                    spannableStringBuilder2 = null;
                } else {
                    spannableStringBuilder2 = new SpannableStringBuilder(strH);
                    spannableStringBuilder2.setSpan(new ForegroundColorSpan(i13), iIndexOf3, iIndexOf3 + length2, 33);
                }
                Log.d("SuggestionsAdapter", " matchText1 = " + ((Object) spannableStringBuilder2));
                CharSequence charSequence = strH;
                if (spannableStringBuilder2 != null) {
                    charSequence = spannableStringBuilder2;
                }
                i(textView, charSequence);
            } else {
                i(textView, strH);
            }
        }
        Context context = this.f1003s;
        TextView textView2 = b4Var.f982b;
        if (textView2 != null) {
            String strH2 = h(cursor, this.f1009z);
            if (strH2 != null) {
                if (this.w == null) {
                    TypedValue typedValue = new TypedValue();
                    context.getTheme().resolveAttribute(com.sec.android.app.launcher.R.attr.textColorSearchUrl, typedValue, true);
                    this.w = context.getResources().getColorStateList(typedValue.resourceId);
                }
                SpannableString spannableString = new SpannableString(strH2);
                z2 = false;
                spannableString.setSpan(new TextAppearanceSpan(null, 0, 0, this.w, null), 0, strH2.length(), 33);
                z3 = true;
                charSequenceH = spannableString;
            } else {
                z2 = false;
                z3 = false;
                charSequenceH = h(cursor, this.f1008y);
            }
            if (TextUtils.isEmpty(charSequenceH)) {
                if (textView != null) {
                    textView.setSingleLine(z2);
                    textView.setMaxLines(2);
                }
            } else if (textView != null) {
                textView.setSingleLine(true);
                textView.setMaxLines(1);
            }
            if (z3) {
                i(textView2, charSequenceH);
            } else {
                String strH3 = h(cursor, this.f1008y);
                if (length2 == 0 || textView == null || strH3 == null) {
                    iIndexOf = -1;
                } else {
                    char[] cArrB1 = k9.c.B0(textView.getPaint(), strH3, string.toCharArray());
                    if (cArrB1 != null) {
                        String str2 = new String(cArrB1);
                        iIndexOf2 = strH3.toLowerCase().indexOf(str2.toLowerCase());
                        length = str2.length();
                        i10 = -1;
                    } else {
                        iIndexOf = strH3.toLowerCase().indexOf(string.toLowerCase());
                    }
                    if (iIndexOf2 != i10 || length <= 0 || strH3 == null) {
                        spannableStringBuilder = null;
                    } else {
                        spannableStringBuilder = new SpannableStringBuilder(strH3);
                        spannableStringBuilder.setSpan(new ForegroundColorSpan(i13), iIndexOf2, length + iIndexOf2, 33);
                    }
                    if (spannableStringBuilder != null) {
                        i(textView2, spannableStringBuilder);
                    } else if (strH3 != null) {
                        i(textView2, strH3);
                    } else {
                        textView2.setVisibility(8);
                    }
                }
                i10 = -1;
                int i14 = length2;
                iIndexOf2 = iIndexOf;
                length = i14;
                if (iIndexOf2 != i10) {
                    spannableStringBuilder = null;
                } else {
                    spannableStringBuilder = null;
                }
                if (spannableStringBuilder != null) {
                    i(textView2, spannableStringBuilder);
                } else if (strH3 != null) {
                    i(textView2, strH3);
                } else {
                    textView2.setVisibility(8);
                }
            }
        }
        ImageView imageView = b4Var.f983c;
        if (imageView != null) {
            int i15 = this.A;
            if (i15 == -1) {
                drawableF = null;
            } else {
                drawableF = f(cursor.getString(i15));
                if (drawableF == null) {
                    ComponentName searchActivity = this.f1002r.getSearchActivity();
                    String strFlattenToShortString = searchActivity.flattenToShortString();
                    WeakHashMap weakHashMap = this.f1004t;
                    if (weakHashMap.containsKey(strFlattenToShortString)) {
                        Drawable.ConstantState constantState = (Drawable.ConstantState) weakHashMap.get(strFlattenToShortString);
                        drawableF = constantState == null ? null : constantState.newDrawable(context.getResources());
                    } else {
                        PackageManager packageManager = context.getPackageManager();
                        try {
                            ActivityInfo activityInfo = packageManager.getActivityInfo(searchActivity, 128);
                            int iconResource = activityInfo.getIconResource();
                            if (iconResource != 0) {
                                drawable = packageManager.getDrawable(searchActivity.getPackageName(), iconResource, activityInfo.applicationInfo);
                                if (drawable == null) {
                                    StringBuilder sbF = b3.f("Invalid icon resource ", iconResource, " for ");
                                    sbF.append(searchActivity.flattenToShortString());
                                    Log.w("SuggestionsAdapter", sbF.toString());
                                    drawable = null;
                                }
                            } else {
                                drawable = null;
                            }
                        } catch (PackageManager.NameNotFoundException e3) {
                            Log.w("SuggestionsAdapter", e3.toString());
                        }
                        weakHashMap.put(strFlattenToShortString, drawable == null ? null : drawable.getConstantState());
                        drawableF = drawable;
                    }
                    if (drawableF == null) {
                        drawableF = context.getPackageManager().getDefaultActivityIcon();
                    }
                }
            }
            imageView.setImageDrawable(drawableF);
            if (drawableF == null) {
                imageView.setVisibility(8);
            } else {
                imageView.setVisibility(0);
                drawableF.setVisible(false, false);
                drawableF.setVisible(true, false);
            }
        }
        ImageView imageView2 = b4Var.f984d;
        if (imageView2 == null) {
            i6 = 1;
        } else {
            int i16 = this.B;
            Drawable drawableF2 = i16 == -1 ? null : f(cursor.getString(i16));
            imageView2.setImageDrawable(drawableF2);
            if (drawableF2 == null) {
                imageView2.setVisibility(8);
                i6 = 1;
            } else {
                imageView2.setVisibility(0);
                drawableF2.setVisible(false, false);
                i6 = 1;
                drawableF2.setVisible(true, false);
            }
        }
        int i17 = this.f1006v;
        ImageView imageView3 = b4Var.f985e;
        if (i17 != 2 && (i17 != i6 || (i12 & 1) == 0)) {
            imageView3.setVisibility(8);
            return;
        }
        imageView3.setVisibility(0);
        if (textView != null) {
            imageView3.setTag(textView.getText());
        }
        imageView3.setOnClickListener(this);
    }

    @Override // d1.b
    public final void b(Cursor cursor) {
        try {
            super.b(cursor);
            if (cursor != null) {
                this.f1007x = cursor.getColumnIndex("suggest_text_1");
                this.f1008y = cursor.getColumnIndex("suggest_text_2");
                this.f1009z = cursor.getColumnIndex("suggest_text_2_url");
                this.A = cursor.getColumnIndex("suggest_icon_1");
                this.B = cursor.getColumnIndex("suggest_icon_2");
                this.C = cursor.getColumnIndex("suggest_flags");
            }
        } catch (Exception e3) {
            Log.e("SuggestionsAdapter", "error changing cursor and caching columns", e3);
        }
    }

    @Override // d1.b
    public final String c(Cursor cursor) {
        String strH;
        String strH2;
        if (cursor == null) {
            return null;
        }
        String strH3 = h(cursor, cursor.getColumnIndex("suggest_intent_query"));
        if (strH3 != null) {
            return strH3;
        }
        SearchableInfo searchableInfo = this.f1002r;
        if (searchableInfo.shouldRewriteQueryFromData() && (strH2 = h(cursor, cursor.getColumnIndex("suggest_intent_data"))) != null) {
            return strH2;
        }
        if (!searchableInfo.shouldRewriteQueryFromText() || (strH = h(cursor, cursor.getColumnIndex("suggest_text_1"))) == null) {
            return null;
        }
        return strH;
    }

    @Override // d1.b
    public final View d(ViewGroup viewGroup) {
        View viewInflate = this.f1000p.inflate(this.f998n, viewGroup, false);
        viewInflate.setTag(new b4(viewInflate));
        ((ImageView) viewInflate.findViewById(com.sec.android.app.launcher.R.id.edit_query)).setImageResource(this.f1005u);
        return viewInflate;
    }

    public final Drawable e(Uri uri) throws FileNotFoundException {
        int identifier;
        String authority = uri.getAuthority();
        if (TextUtils.isEmpty(authority)) {
            throw new FileNotFoundException(b3.e("No authority: ", uri));
        }
        try {
            Resources resourcesForApplication = this.f1003s.getPackageManager().getResourcesForApplication(authority);
            List<String> pathSegments = uri.getPathSegments();
            if (pathSegments == null) {
                throw new FileNotFoundException(b3.e("No path: ", uri));
            }
            int size = pathSegments.size();
            if (size == 1) {
                try {
                    identifier = Integer.parseInt(pathSegments.get(0));
                } catch (NumberFormatException unused) {
                    throw new FileNotFoundException(b3.e("Single path segment is not a resource ID: ", uri));
                }
            } else {
                if (size != 2) {
                    throw new FileNotFoundException(b3.e("More than two path segments: ", uri));
                }
                identifier = resourcesForApplication.getIdentifier(pathSegments.get(1), pathSegments.get(0), authority);
            }
            if (identifier != 0) {
                return resourcesForApplication.getDrawable(identifier);
            }
            throw new FileNotFoundException(b3.e("No resource found for: ", uri));
        } catch (PackageManager.NameNotFoundException unused2) {
            throw new FileNotFoundException(b3.e("No package found for authority: ", uri));
        }
    }

    public final Drawable f(String str) throws FileNotFoundException {
        WeakHashMap weakHashMap = this.f1004t;
        Context context = this.f1003s;
        Drawable drawableE = null;
        if (str != null && !str.isEmpty() && !"0".equals(str)) {
            try {
                int i6 = Integer.parseInt(str);
                String str2 = "android.resource://" + context.getPackageName() + "/" + i6;
                Drawable.ConstantState constantState = (Drawable.ConstantState) weakHashMap.get(str2);
                Drawable drawableNewDrawable = constantState == null ? null : constantState.newDrawable();
                if (drawableNewDrawable != null) {
                    return drawableNewDrawable;
                }
                Object obj = n0.g.f17990a;
                Drawable drawableB = o0.b.b(context, i6);
                if (drawableB != null) {
                    weakHashMap.put(str2, drawableB.getConstantState());
                }
                return drawableB;
            } catch (Resources.NotFoundException unused) {
                Log.w("SuggestionsAdapter", "Icon resource not found: ".concat(str));
                return null;
            } catch (NumberFormatException unused2) {
                Drawable.ConstantState constantState2 = (Drawable.ConstantState) weakHashMap.get(str);
                Drawable drawableNewDrawable2 = constantState2 == null ? null : constantState2.newDrawable();
                if (drawableNewDrawable2 != null) {
                    return drawableNewDrawable2;
                }
                Uri uri = Uri.parse(str);
                try {
                    if ("android.resource".equals(uri.getScheme())) {
                        try {
                            drawableE = e(uri);
                        } catch (Resources.NotFoundException unused3) {
                            throw new FileNotFoundException("Resource does not exist: " + uri);
                        }
                    } else {
                        InputStream inputStreamOpenInputStream = context.getContentResolver().openInputStream(uri);
                        if (inputStreamOpenInputStream == null) {
                            throw new FileNotFoundException("Failed to open " + uri);
                        }
                        try {
                            Drawable drawableCreateFromStream = Drawable.createFromStream(inputStreamOpenInputStream, null);
                            try {
                                inputStreamOpenInputStream.close();
                            } catch (IOException e3) {
                                Log.e("SuggestionsAdapter", "Error closing icon stream for " + uri, e3);
                            }
                            drawableE = drawableCreateFromStream;
                        } catch (Throwable th2) {
                            try {
                                inputStreamOpenInputStream.close();
                            } catch (IOException e10) {
                                Log.e("SuggestionsAdapter", "Error closing icon stream for " + uri, e10);
                            }
                            throw th2;
                        }
                    }
                } catch (FileNotFoundException e11) {
                    Log.w("SuggestionsAdapter", "Icon not found: " + uri + ", " + e11.getMessage());
                }
                if (drawableE != null) {
                    weakHashMap.put(str, drawableE.getConstantState());
                }
            }
        }
        return drawableE;
    }

    public final Cursor g(SearchableInfo searchableInfo, String str) {
        String suggestAuthority;
        String[] strArr = null;
        if (searchableInfo == null || (suggestAuthority = searchableInfo.getSuggestAuthority()) == null) {
            return null;
        }
        Uri.Builder builderFragment = new Uri.Builder().scheme("content").authority(suggestAuthority).query("").fragment("");
        String suggestPath = searchableInfo.getSuggestPath();
        if (suggestPath != null) {
            builderFragment.appendEncodedPath(suggestPath);
        }
        builderFragment.appendPath("search_suggest_query");
        String suggestSelection = searchableInfo.getSuggestSelection();
        if (suggestSelection != null) {
            strArr = new String[]{str};
        } else {
            builderFragment.appendPath(str);
        }
        builderFragment.appendQueryParameter("limit", String.valueOf(50));
        return this.f1003s.getContentResolver().query(builderFragment.build(), null, suggestSelection, strArr, null);
    }

    @Override // d1.b, android.widget.BaseAdapter, android.widget.SpinnerAdapter
    public final View getDropDownView(int i6, View view, ViewGroup viewGroup) {
        try {
            return super.getDropDownView(i6, view, viewGroup);
        } catch (RuntimeException e3) {
            Log.w("SuggestionsAdapter", "Search suggestions cursor threw exception.", e3);
            View viewInflate = this.f1000p.inflate(this.f999o, viewGroup, false);
            if (viewInflate != null) {
                ((b4) viewInflate.getTag()).f981a.setText(e3.toString());
            }
            return viewInflate;
        }
    }

    @Override // d1.b, android.widget.Adapter
    public final View getView(int i6, View view, ViewGroup viewGroup) {
        try {
            return super.getView(i6, view, viewGroup);
        } catch (RuntimeException e3) {
            Log.w("SuggestionsAdapter", "Search suggestions cursor threw exception.", e3);
            View viewD = d(viewGroup);
            ((b4) viewD.getTag()).f981a.setText(e3.toString());
            return viewD;
        }
    }

    @Override // android.widget.BaseAdapter, android.widget.Adapter
    public final boolean hasStableIds() {
        return false;
    }

    @Override // android.widget.BaseAdapter
    public final void notifyDataSetChanged() {
        super.notifyDataSetChanged();
        Cursor cursor = this.f8263i;
        Bundle extras = cursor != null ? cursor.getExtras() : null;
        if (extras != null) {
            extras.getBoolean("in_progress");
        }
    }

    @Override // android.widget.BaseAdapter
    public final void notifyDataSetInvalidated() {
        super.notifyDataSetInvalidated();
        Cursor cursor = this.f8263i;
        Bundle extras = cursor != null ? cursor.getExtras() : null;
        if (extras != null) {
            extras.getBoolean("in_progress");
        }
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        Object tag = view.getTag();
        if (tag instanceof CharSequence) {
            this.f1001q.q((CharSequence) tag);
        }
    }
}
