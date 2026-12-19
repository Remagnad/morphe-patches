package g9;

import android.app.SearchableInfo;
import android.content.ComponentName;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.net.Uri;
import android.os.CancellationSignal;
import android.text.TextUtils;
import android.util.Log;
import com.honeyspace.common.constants.ParserConstants;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.ItemKt;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.ListIterator;
import java.util.StringTokenizer;
import java.util.regex.Pattern;
import kotlin.coroutines.Continuation;

/* JADX INFO: loaded from: classes.dex */
public final class y2 extends f0 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final f9.c1 f12052k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final SearchableInfo f12053l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ContentResolver f12054m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f12055n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f12056o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final String f12057p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final String f12058q;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y2(f9.c1 c1Var, String str, SearchableInfo searchableInfo, ContentResolver contentResolver) {
        super(c1Var.f10464a, str);
        gi.k.m(str, "keyword");
        this.f12052k = c1Var;
        this.f12053l = searchableInfo;
        this.f12054m = contentResolver;
        this.f12055n = "SearchEngineSearchableLegacy";
        this.f12056o = 20;
        this.f12057p = "intent_extra_from";
        this.f12058q = "intent_extra_target_type";
    }

    public static String m(Cursor cursor, String str) {
        int columnIndex = cursor.getColumnIndex(str);
        if (columnIndex < 0) {
            return null;
        }
        return cursor.getString(columnIndex);
    }

    /* JADX WARN: Code duplicated, block: B:29:0x005f A[Catch: Exception -> 0x0067, TRY_LEAVE, TryCatch #2 {Exception -> 0x0067, blocks: (B:3:0x0004, B:5:0x000c, B:11:0x001e, B:13:0x0024, B:15:0x002a, B:16:0x002e, B:18:0x003b, B:21:0x0051, B:26:0x0059, B:27:0x005c, B:29:0x005f, B:20:0x0045, B:24:0x0057), top: B:38:0x0004, inners: #0, #1 }] */
    @Override // g9.f0
    public final Object g(v vVar, Continuation continuation) {
        c9.w0 v0Var;
        String suggestSelection;
        String[] strArr;
        String str = this.f11732e;
        SearchableInfo searchableInfo = this.f12053l;
        try {
            Uri uriK = k(searchableInfo, this.f11733h);
            if (uriK != null) {
                String strL = this.f11733h;
                CancellationSignal cancellationSignal = vVar.f12007b;
                v0Var = null;
                if (!(strL.length() > 0) || searchableInfo.getSuggestSelection() == null) {
                    suggestSelection = null;
                    strArr = null;
                } else {
                    if (searchableInfo.semShouldIncludeInInsightSearch()) {
                        strL = l(strL);
                    }
                    suggestSelection = searchableInfo.getSuggestSelection();
                    strArr = new String[]{strL};
                }
                Cursor cursorQuery = this.f12054m.query(uriK, null, suggestSelection, strArr, null, cancellationSignal);
                if (cursorQuery != null) {
                    try {
                        c9.w0 w0VarJ = j(vVar.b(), searchableInfo, b(), cursorQuery);
                        k9.c.l(cursorQuery, null);
                        v0Var = w0VarJ;
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            k9.c.l(cursorQuery, th2);
                            throw th3;
                        }
                    }
                }
                if (v0Var == null) {
                    v0Var = new c9.v0(str, this.f11733h);
                }
            } else {
                v0Var = new c9.v0(str, this.f11733h);
            }
        } catch (Exception unused) {
            Log.w(this.f12055n, "queryImpl: fail get result " + searchableInfo.getSuggestPackage());
            v0Var = new c9.v0(str, this.f11733h);
        }
        return uh.a.O(v0Var);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:44:0x0129  */
    /* JADX WARN: Code duplicated, block: B:69:0x018f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:71:0x0192  */
    /* JADX WARN: Code duplicated, block: B:74:0x0199 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:75:0x019b  */
    /* JADX WARN: Code duplicated, block: B:76:0x01a0  */
    /* JADX WARN: Code duplicated, block: B:79:0x01a4  */
    /* JADX WARN: Code duplicated, block: B:80:0x01a6  */
    public final c9.w0 j(Context context, SearchableInfo searchableInfo, String str, Cursor cursor) {
        c9.i0 i0VarD;
        boolean z2;
        boolean z3;
        Uri uri;
        Uri uriWithAppendedPath;
        String str2 = "Search Result Cursor Size [" + cursor.getCount() + "] " + searchableInfo.getSuggestPackage();
        String str3 = this.f12055n;
        Log.d(str3, str2);
        int count = cursor.getCount();
        c9.w0 w0Var = new c9.w0(a(), b());
        String suggestPackage = searchableInfo.getSuggestPackage();
        gi.k.l(suggestPackage, "searchableInfo.suggestPackage");
        w0Var.n(suggestPackage);
        String className = searchableInfo.getSearchActivity().getClassName();
        gi.k.l(className, "searchableInfo.searchActivity.className");
        w0Var.h(className);
        f9.c1 c1Var = this.f12052k;
        w0Var.l(c1Var.d());
        Intent intentF = c1Var.f();
        if (intentF == null) {
            intentF = context.getPackageManager().getLaunchIntentForPackage(c1Var.g());
        }
        w0Var.m(intentF);
        w0Var.o(b());
        w0Var.k(c1Var.c());
        w0Var.j(c1Var.b());
        w0Var.i(count);
        Intent intentH = c1Var.h();
        if (intentH != null) {
            intentH.putExtra("query", w0Var.e());
        } else {
            intentH = null;
        }
        w0Var.p(intentH);
        if (count == 0) {
            android.support.v4.media.e.y("buildResult: empty result for ", a(), str3);
            return w0Var;
        }
        String strSemGetSearchLayoutStyle = searchableInfo.semGetSearchLayoutStyle();
        if (strSemGetSearchLayoutStyle == null) {
            strSemGetSearchLayoutStyle = "suggest_template_default";
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        ArrayList arrayList = new ArrayList();
        cursor.moveToFirst();
        while (true) {
            switch (strSemGetSearchLayoutStyle) {
                case "suggest_template_planner":
                    i0VarD = c9.p0.f4246e.e(cursor, searchableInfo);
                    break;
                case "suggest_template_history_call":
                    i0VarD = c9.s0.f4259e.d(cursor, searchableInfo);
                    break;
                case "suggest_template_history_web":
                    i0VarD = c9.q0.f4253e.d(cursor, searchableInfo);
                    break;
                case "suggest_template_content_image":
                    i0VarD = c9.p0.d(cursor, searchableInfo);
                    break;
                case "suggest_template_content_music":
                    i0VarD = c9.r0.f4255e.d(cursor, searchableInfo);
                    break;
                case "suggest_template_content_voice":
                    i0VarD = c9.t0.f4260e.d(cursor, searchableInfo);
                    break;
                default:
                    i0VarD = c9.o0.d(cursor, searchableInfo);
                    break;
            }
            if (i0VarD.f()) {
                z3 = false;
                strSemGetSearchLayoutStyle = strSemGetSearchLayoutStyle;
            } else {
                if (i0VarD.e() == null) {
                    String suggestIntentAction = searchableInfo.getSuggestIntentAction();
                    String suggestIntentData = searchableInfo.getSuggestIntentData();
                    ComponentName searchActivity = searchableInfo.getSearchActivity();
                    String strM = m(cursor, "suggest_target_type");
                    String strM2 = m(cursor, "suggest_intent_action");
                    String strM3 = m(cursor, "suggest_intent_data");
                    String strM4 = m(cursor, "suggest_intent_data_id");
                    String strM5 = m(cursor, "suggest_intent_extra_data");
                    if (strM2 != null) {
                        suggestIntentAction = strM2;
                    }
                    Intent intent = new Intent(suggestIntentAction);
                    if (strM3 == null || strM3.length() == 0) {
                        if (!(suggestIntentData == null || suggestIntentData.length() == 0)) {
                            if (strM3 != null) {
                                suggestIntentData = strM3;
                            }
                            uri = Uri.parse(suggestIntentData);
                            if (uri != null) {
                                if (strM4 != null) {
                                    uriWithAppendedPath = Uri.withAppendedPath(uri, strM4);
                                } else {
                                    uriWithAppendedPath = null;
                                }
                                if (uriWithAppendedPath != null) {
                                    uri = uriWithAppendedPath;
                                }
                            } else {
                                uri = null;
                            }
                            intent.setData(uri);
                        }
                    } else {
                        if (strM3 != null) {
                            suggestIntentData = strM3;
                        }
                        uri = Uri.parse(suggestIntentData);
                        if (uri != null) {
                            if (strM4 != null) {
                                uriWithAppendedPath = Uri.withAppendedPath(uri, strM4);
                            } else {
                                uriWithAppendedPath = null;
                            }
                            if (uriWithAppendedPath != null) {
                                uri = uriWithAppendedPath;
                            }
                        } else {
                            uri = null;
                        }
                        intent.setData(uri);
                    }
                    if (strM5 != null) {
                        intent.putExtra("intent_extra_data_key", strM5);
                    }
                    if (str != null) {
                        intent.putExtra("query", str);
                    }
                    if (strM != null) {
                        intent.putExtra(this.f12058q, strM);
                    }
                    intent.setComponent(searchActivity);
                    intent.putExtra(this.f12057p, "com.samsung.android.app.galaxyfinder");
                    intent.addFlags(268468224);
                    i0VarD.j(intent);
                }
                String strB = i0VarD.b();
                c9.d0 d0Var = (c9.d0) linkedHashMap.get(strB);
                if (d0Var == null) {
                    d0Var = new c9.d0();
                    gi.k.m(strB, "<set-?>");
                    d0Var.f4209f = strB;
                    d0Var.f4208e = 0;
                    linkedHashMap.put(strB, d0Var);
                    z2 = false;
                } else {
                    z2 = false;
                }
                d0Var.a().add(i0VarD);
                arrayList.add(i0VarD);
                if (arrayList.size() < this.f12056o) {
                    z3 = z2;
                }
            }
            if (cursor.moveToNext()) {
                strSemGetSearchLayoutStyle = strSemGetSearchLayoutStyle;
            } else {
                z2 = z3;
            }
        }
        Iterator it = linkedHashMap.keySet().iterator();
        while (it.hasNext()) {
            c9.d0 d0Var2 = (c9.d0) linkedHashMap.get((String) it.next());
            if (d0Var2 != null) {
                d0Var2.h(d0Var2.a().size());
                String strB2 = d0Var2.b();
                if (!((strB2 == null || strB2.length() == 0) ? true : z2)) {
                    ArrayList arrayListB = w0Var.b();
                    d0Var2.i(d0Var2.b());
                    arrayListB.add(d0Var2);
                }
                w0Var.b().addAll(d0Var2.a());
            }
        }
        return w0Var;
    }

    public final Uri k(SearchableInfo searchableInfo, String str) {
        Uri.Builder builder = new Uri.Builder();
        builder.scheme("content");
        builder.authority(searchableInfo.getSuggestAuthority());
        if (searchableInfo.getSuggestPath() != null) {
            StringTokenizer stringTokenizer = new StringTokenizer(searchableInfo.getSuggestPath(), "/");
            while (stringTokenizer.hasMoreElements()) {
                builder.appendPath(stringTokenizer.nextToken());
            }
        }
        if (searchableInfo.semShouldIncludeInInsightSearch()) {
            builder.appendPath("search_suggest_regex_query");
        } else {
            builder.appendPath("search_suggest_query");
        }
        if (searchableInfo.getSuggestSelection() == null && !TextUtils.isEmpty(str)) {
            if (searchableInfo.semShouldIncludeInInsightSearch()) {
                builder.appendPath(l(str));
            } else {
                builder.appendPath(str);
            }
        }
        if (searchableInfo.semShouldIncludeInInsightSearch() && !TextUtils.isEmpty(b())) {
            builder.appendQueryParameter("limit", String.valueOf(this.f12056o));
        }
        return builder.build();
    }

    public final String l(String str) {
        Collection collectionS0;
        String str2;
        if (!TextUtils.isEmpty(str)) {
            b bVar = b.f11650s;
            StringBuilder sb2 = new StringBuilder();
            Pattern patternCompile = Pattern.compile("\\.+");
            gi.k.m(str, "str");
            if (gi.k.d(ItemKt.OLD_DELIMITER_USER_ID, str) || gi.k.d("|", str) || gi.k.d("", str) || gi.k.d(ParserConstants.NEW_LINE, str) || gi.k.d(".", str)) {
                sb2.append("");
                sb2.append(str);
                sb2.append(ParserConstants.NEW_LINE);
                str = String.valueOf(sb2);
            } else {
                Pattern patternCompile2 = Pattern.compile("\\p{Space}+");
                gi.k.l(patternCompile2, "compile(pattern)");
                String strReplaceAll = patternCompile2.matcher(str).replaceAll(" . ");
                gi.k.l(strReplaceAll, "nativePattern.matcher(in…).replaceAll(replacement)");
                ArrayList arrayList = new ArrayList();
                List listA = new dn.f("\\p{Space}+").a(strReplaceAll);
                if (listA.isEmpty()) {
                    collectionS0 = nm.o.f18313e;
                    break;
                }
                ListIterator listIterator = listA.listIterator(listA.size());
                while (true) {
                    if (!listIterator.hasPrevious()) {
                        collectionS0 = nm.o.f18313e;
                        break;
                    }
                    if (!(((String) listIterator.previous()).length() == 0)) {
                        collectionS0 = nm.m.S0(listA, listIterator.nextIndex() + 1);
                        break;
                    }
                }
                String[] strArr = (String[]) collectionS0.toArray(new String[0]);
                int length = strArr.length;
                for (int i6 = 0; i6 < length; i6++) {
                    String str3 = strArr[i6];
                    gi.k.j(patternCompile);
                    if (patternCompile.matcher(str3).matches()) {
                        arrayList.add(strArr[i6]);
                        if (i6 < length - 1) {
                            String str4 = strArr[i6 + 1];
                            gi.k.j(patternCompile);
                            if (!patternCompile.matcher(str4).matches()) {
                                if (gi.k.d(bVar, b.f11651t)) {
                                    Iterator it = arrayList.iterator();
                                    while (true) {
                                        if (!it.hasNext()) {
                                            Iterator it2 = arrayList.iterator();
                                            while (true) {
                                                if (!it2.hasNext()) {
                                                    Iterator it3 = arrayList.iterator();
                                                    while (true) {
                                                        if (!it3.hasNext()) {
                                                            str2 = null;
                                                        } else if (gi.k.d(".", (String) it3.next())) {
                                                        }
                                                    }
                                                } else if (gi.k.d(ItemKt.OLD_DELIMITER_USER_ID, (String) it2.next())) {
                                                    str2 = ItemKt.OLD_DELIMITER_USER_ID;
                                                }
                                            }
                                        } else if (gi.k.d("|", (String) it.next())) {
                                        }
                                        str2 = "|";
                                    }
                                } else {
                                    Iterator it4 = arrayList.iterator();
                                    while (true) {
                                        if (!it4.hasNext()) {
                                            Iterator it5 = arrayList.iterator();
                                            while (true) {
                                                if (!it5.hasNext()) {
                                                    Iterator it6 = arrayList.iterator();
                                                    while (true) {
                                                        if (!it6.hasNext()) {
                                                            str2 = null;
                                                        } else if (gi.k.d(".", (String) it6.next())) {
                                                        }
                                                    }
                                                } else if (gi.k.d("|", (String) it5.next())) {
                                                    str2 = "|";
                                                }
                                            }
                                        } else if (gi.k.d(ItemKt.OLD_DELIMITER_USER_ID, (String) it4.next())) {
                                        }
                                        str2 = ItemKt.OLD_DELIMITER_USER_ID;
                                    }
                                }
                                if (str2 != null) {
                                    sb2.append("");
                                    sb2.append(str2);
                                    sb2.append(ParserConstants.NEW_LINE);
                                }
                                arrayList.clear();
                            }
                        }
                    } else {
                        String str5 = strArr[i6];
                        if (str5 != null) {
                            sb2.append("");
                            sb2.append(str5);
                            sb2.append(ParserConstants.NEW_LINE);
                        }
                    }
                }
                str = String.valueOf(sb2);
            }
        }
        Log.d(this.f12055n, android.support.v4.media.e.l("doEncodeQuery() mQueryText l: ", str.length()));
        return str;
    }
}
