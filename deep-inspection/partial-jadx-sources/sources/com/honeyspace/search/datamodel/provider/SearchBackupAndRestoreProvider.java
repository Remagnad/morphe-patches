package com.honeyspace.search.datamodel.provider;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.support.v4.media.e;
import android.text.TextUtils;
import android.util.Log;
import com.google.gson.j;
import com.google.gson.reflect.TypeToken;
import com.samsung.android.lib.episode.EpisodeProvider;
import com.samsung.android.lib.episode.Scene;
import com.samsung.android.lib.episode.SceneResult;
import com.samsung.android.lib.episode.SourceInfo;
import dagger.hilt.android.EntryPointAccessors;
import dn.n;
import e9.c;
import f9.p1;
import f9.t0;
import f9.v;
import f9.y;
import g9.w;
import gi.k;
import gl.t;
import java.io.IOException;
import java.io.StringReader;
import java.io.StringWriter;
import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.StringTokenizer;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: loaded from: classes.dex */
public final class SearchBackupAndRestoreProvider extends EpisodeProvider {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final boolean f6287j = c.f9252c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f6288e = "SearchBackupAndRestoreProvider";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f6289h = "Finder";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f6290i = "2.0";

    public static LinkedHashMap a(String str) {
        if (str == null) {
            return null;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        StringTokenizer stringTokenizer = new StringTokenizer(str, ",");
        if (stringTokenizer.countTokens() <= 0) {
            return null;
        }
        while (stringTokenizer.hasMoreTokens()) {
            String strNextToken = stringTokenizer.nextToken();
            if (strNextToken != null && n.h0(strNextToken, "=", false)) {
                List listD0 = n.D0(strNextToken, new String[]{"="});
                if (listD0.size() == 2) {
                    linkedHashMap.put(listD0.get(0), Boolean.valueOf(Boolean.parseBoolean((String) listD0.get(1))));
                }
            }
        }
        return linkedHashMap;
    }

    public static Scene.Builder b(int i6, String str, boolean z2) {
        int i10 = z2 ? 1 : 0;
        Scene.Builder builder = new Scene.Builder(str).setValue(Integer.valueOf(i10)).setDefault(i10 == i6);
        k.l(builder, "Builder(key)\n           …chStatus == defaultValue)");
        return builder;
    }

    @Override // com.samsung.android.lib.episode.EpisodeProvider, android.content.ContentProvider
    public final Bundle call(String str, String str2, Bundle bundle) {
        k.m(str, "method");
        Bundle bundle2 = new Bundle();
        if (!k.d(str, "insertPreference")) {
            return super.call(str, str2, bundle);
        }
        if (bundle != null) {
            BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getIO()), null, null, new j9.c(this, bundle, null), 3, null);
        }
        return bundle2;
    }

    @Override // com.samsung.android.lib.episode.EpisodeProvider
    public final List getKeySet() {
        ArrayList arrayList = new ArrayList();
        arrayList.add("/Finder/Settings/ShowSuggestedApps");
        arrayList.add("/Finder/Settings/ShowSearchSuggestions");
        arrayList.add("/Finder/Settings/ShowSettingsSuggestions");
        arrayList.add("/Finder/Settings/ShowDownloadsAndScreenshots");
        arrayList.add("/Finder/Settings/ShowSearchHistory");
        arrayList.add("/Finder/Settings/ShowHiddenApps");
        arrayList.add("/Finder/Settings/AddFinderIcon");
        arrayList.add("/Finder/Settings/ShowAppOptionsSearches");
        arrayList.add("/Finder/Settings/ManageApps");
        if (f6287j) {
            arrayList.add("/Finder/Settings/SearchHistoryKeywords");
            arrayList.add("/Finder/Settings/AppLaunchHistory");
        }
        return arrayList;
    }

    @Override // com.samsung.android.lib.episode.EpisodeProvider
    public final String getUID() {
        return this.f6289h;
    }

    /* JADX WARN: Code duplicated, block: B:40:0x00ad  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @Override // com.samsung.android.lib.episode.EpisodeProvider
    public final List getValues(List list) {
        Scene sceneBuild;
        boolean z2;
        Log.i(this.f6288e, e.l("getValues() called : ", list != null ? list.size() : 0));
        ArrayList arrayList = new ArrayList();
        Context context = getContext();
        if (context != null && list != null) {
            Iterator it = list.iterator();
            while (it.hasNext()) {
                String str = (String) it.next();
                int iHashCode = str.hashCode();
                boolean z3 = f6287j;
                Scene.Builder builderB = null;
                switch (iHashCode) {
                    case -1895336910:
                        if (str.equals("/Finder/Settings/ShowDownloadsAndScreenshots")) {
                            builderB = b(1, str, context.getSharedPreferences("pref_default", 0).getBoolean("show_downloads_screenshots", true));
                        }
                        break;
                    case -1805825852:
                        if (str.equals("/Finder/Settings/SearchHistoryKeywords") && z3) {
                            Scene.Builder builder = new Scene.Builder(str);
                            String string = context.getSharedPreferences("pref_search_history", 0).getString("pref_search_history", null);
                            if (!(string == null || string.length() == 0)) {
                                builder.setValue(string, true);
                            }
                            builderB = builder;
                        }
                        break;
                    case -1643174440:
                        if (str.equals("/Finder/Settings/ShowSearchSuggestions")) {
                            builderB = b(1, str, context.getSharedPreferences("pref_default", 0).getBoolean("show_search_suggestions", true));
                        }
                        break;
                    case -1198553429:
                        if (str.equals("/Finder/Settings/ShowHiddenApps")) {
                            builderB = b(0, str, context.getSharedPreferences("pref_default", 0).getBoolean("show_hidden_apps", false));
                        }
                        break;
                    case -661365470:
                        if (str.equals("/Finder/Settings/ShowAppOptionsSearches")) {
                            builderB = b(1, str, context.getSharedPreferences("pref_default", 0).getBoolean("show_app_options_searches", true));
                        }
                        break;
                    case -355589934:
                        if (str.equals("/Finder/Settings/AppLaunchHistory") && z3) {
                            builderB = new Scene.Builder(str);
                            Map<String, ?> all = context.getSharedPreferences("pref_app_search_history", 0).getAll();
                            k.k(all, "null cannot be cast to non-null type java.util.HashMap<kotlin.String, kotlin.Long>{ kotlin.collections.TypeAliasesKt.HashMap<kotlin.String, kotlin.Long> }");
                            HashMap map = (HashMap) all;
                            if (!map.isEmpty()) {
                                Type type = new TypeToken<HashMap<String, Long>>() { // from class: com.honeyspace.search.datamodel.provider.SearchBackupAndRestoreProvider$getValues$1$1$sceneBuilder$typeToken$1
                                }.getType();
                                j jVar = new j();
                                StringWriter stringWriter = new StringWriter();
                                try {
                                    jVar.i(map, type, jVar.f(stringWriter));
                                    builderB.setValue(stringWriter.toString(), true);
                                } catch (IOException e3) {
                                    throw new com.google.gson.n(e3);
                                }
                            }
                        }
                        break;
                    case 197450813:
                        if (str.equals("/Finder/Settings/ShowSettingsSuggestions")) {
                            builderB = b(1, str, context.getSharedPreferences("pref_default", 0).getBoolean("show_suggested_settings", true));
                        }
                        break;
                    case 321875965:
                        if (str.equals("/Finder/Settings/ShowSearchHistory")) {
                            builderB = b(1, str, context.getSharedPreferences("pref_default", 0).getBoolean("show_search_history", true));
                        }
                        break;
                    case 998778470:
                        if (str.equals("/Finder/Settings/ShowSuggestedApps")) {
                            builderB = b(1, str, context.getSharedPreferences("pref_default", 0).getBoolean("show_suggestion_apps", true));
                        }
                        break;
                    case 1826515721:
                        if (str.equals("/Finder/Settings/ManageApps")) {
                            builderB = new Scene.Builder(str);
                            Map<String, ?> all2 = context.getSharedPreferences("pref_search_locations", 0).getAll();
                            if (all2 != null && (!all2.isEmpty())) {
                                StringBuilder sb2 = new StringBuilder();
                                for (String str2 : all2.keySet()) {
                                    if (sb2.length() > 0) {
                                        sb2.append(",");
                                    }
                                    sb2.append(str2);
                                    sb2.append("=");
                                    sb2.append(all2.get(str2));
                                }
                                String string2 = sb2.toString();
                                if (string2 != null) {
                                    z2 = string2.length() > 0;
                                }
                                if (z2) {
                                    builderB.setValue(string2);
                                }
                            }
                        }
                        break;
                }
                if (builderB != null && (sceneBuild = builderB.build()) != null) {
                    arrayList.add(sceneBuild);
                }
            }
        }
        return arrayList;
    }

    @Override // com.samsung.android.lib.episode.EpisodeProvider
    public final String getVersion() {
        return this.f6290i;
    }

    @Override // com.samsung.android.lib.episode.EpisodeProvider
    public final SceneResult isOpenable(String str) {
        Log.i(this.f6288e, "isOpenable() called : " + str);
        SceneResult.Builder builder = new SceneResult.Builder(str);
        builder.setResult(SceneResult.ResultType.RESULT_FAIL).setErrorType(SceneResult.ErrorType.NOT_SUPPORTED);
        SceneResult sceneResultBuild = builder.build();
        k.l(sceneResultBuild, "resultBuilder.build()");
        return sceneResultBuild;
    }

    @Override // com.samsung.android.lib.episode.EpisodeProvider
    public final boolean isValid(Scene scene, Scene scene2) {
        String key;
        if (scene != null) {
            try {
                key = scene.getKey();
            } catch (Exception unused) {
            }
        } else {
            key = null;
        }
        if (k.d("/Finder/Settings/ManageApps", key)) {
            if (k.d(scene.getKey(), scene2 != null ? scene2.getKey() : null)) {
                return k.d(a(scene.getValue()), a(scene2 != null ? scene2.getValue() : null));
            }
        }
        if (k.d(scene != null ? scene.getKey() : null, scene2 != null ? scene2.getKey() : null)) {
            if (k.d(scene != null ? scene.getValue() : null, scene2 != null ? scene2.getValue() : null)) {
                return true;
            }
        }
        return false;
    }

    @Override // com.samsung.android.lib.episode.EpisodeProvider
    public final void open(String str) {
        Log.i(this.f6288e, e.q("open() called : ", str));
    }

    /* JADX WARN: Code duplicated, block: B:93:0x0217  */
    /* JADX WARN: Failed to find 'out' block for switch in B:24:0x0075. Please report as an issue. */
    @Override // com.samsung.android.lib.episode.EpisodeProvider
    public final List setValues(SourceInfo sourceInfo, List list) {
        Context context;
        Context context2;
        SceneResult.Builder errorType;
        SceneResult.Builder result;
        Context context3;
        SceneResult.Builder result2;
        LinkedHashMap linkedHashMapA;
        Context context4 = getContext();
        String str = null;
        t0 t0VarM0 = context4 != null ? ((t) ((w) EntryPointAccessors.fromApplication(context4, w.class))).m0() : null;
        String str2 = "setValues() called : " + (sourceInfo != null ? sourceInfo.toString() : null) + ", manager : " + t0VarM0;
        String str3 = this.f6288e;
        Log.i(str3, str2);
        boolean z2 = true;
        if (!(list != null && (list.isEmpty() ^ true)) || (context = getContext()) == null) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        Iterator it = list.iterator();
        while (it.hasNext()) {
            Scene scene = (Scene) it.next();
            String key = scene.getKey();
            if (key != null) {
                switch (key.hashCode()) {
                    case -1895336910:
                        context2 = context;
                        if (key.equals("/Finder/Settings/ShowDownloadsAndScreenshots")) {
                            boolean z3 = scene.getValueInt(0) != 0;
                            if (t0VarM0 != null) {
                                t0VarM0.h(z3);
                            }
                            result = new SceneResult.Builder(key).setResult(SceneResult.ResultType.RESULT_OK);
                            k.l(result, "{\n                      …                        }");
                            errorType = result;
                            break;
                        }
                        break;
                    case -1805825852:
                        context3 = context;
                        if (key.equals("/Finder/Settings/SearchHistoryKeywords")) {
                            String value = scene.getValue(null, true);
                            context2 = context3;
                            SharedPreferences.Editor editorEdit = context2.getSharedPreferences("pref_search_history", 0).edit();
                            k.l(editorEdit, "context.getSharedPrefere…)\n                .edit()");
                            editorEdit.putString("pref_search_history", value).apply();
                            y yVar = (y) ((t) ((w) EntryPointAccessors.fromApplication(context2, w.class))).f12499l0.get();
                            yVar.getClass();
                            BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new v(yVar, null), 3, null);
                            result = new SceneResult.Builder(key).setResult(SceneResult.ResultType.RESULT_OK);
                            k.l(result, "{\n                      …                        }");
                            errorType = result;
                        }
                        context2 = context3;
                        break;
                    case -1643174440:
                        context3 = context;
                        if (key.equals("/Finder/Settings/ShowSearchSuggestions")) {
                            boolean z9 = scene.getValueInt(0) != 0;
                            if (t0VarM0 != null) {
                                t0VarM0.l(z9);
                            }
                            result2 = new SceneResult.Builder(key).setResult(SceneResult.ResultType.RESULT_OK);
                            k.l(result2, "{\n                      …                        }");
                            errorType = result2;
                            context2 = context3;
                        }
                        context2 = context3;
                        break;
                    case -1198553429:
                        context3 = context;
                        if (key.equals("/Finder/Settings/ShowHiddenApps")) {
                            boolean z10 = scene.getValueInt(0) != 0;
                            if (t0VarM0 != null) {
                                t0VarM0.i(z10);
                            }
                            result2 = new SceneResult.Builder(key).setResult(SceneResult.ResultType.RESULT_OK);
                            k.l(result2, "{\n                      …                        }");
                            errorType = result2;
                            context2 = context3;
                        }
                        context2 = context3;
                        break;
                    case -661365470:
                        context3 = context;
                        if (key.equals("/Finder/Settings/ShowAppOptionsSearches")) {
                            boolean z11 = scene.getValueInt(0) != 0;
                            if (t0VarM0 != null) {
                                t0VarM0.g(z11);
                            }
                            result2 = new SceneResult.Builder(key).setResult(SceneResult.ResultType.RESULT_OK);
                            k.l(result2, "{\n                      …                        }");
                            errorType = result2;
                            context2 = context3;
                        }
                        context2 = context3;
                        break;
                    case -355589934:
                        if (key.equals("/Finder/Settings/AppLaunchHistory")) {
                            String value2 = scene.getValue(str, z2);
                            HashMap map = (HashMap) (value2 == null ? str : new j().b(new StringReader(value2), TypeToken.get(new TypeToken<HashMap<String, Long>>() { // from class: com.honeyspace.search.datamodel.provider.SearchBackupAndRestoreProvider$setValues$1$1$sceneResultBuilder$typeToken$1
                            }.getType())));
                            f9.j jVar = (f9.j) ((t) ((w) EntryPointAccessors.fromApplication(context, w.class))).f12503m0.get();
                            int size = jVar.f10579f.size();
                            int i6 = jVar.f10577d;
                            if (size >= i6 ? z2 : false) {
                                context3 = context;
                            } else {
                                k.l(map, "map");
                                if (map.isEmpty() ^ z2) {
                                    SharedPreferences.Editor editorEdit2 = context.getSharedPreferences("pref_bnr_app_search_history", 0).edit();
                                    k.l(editorEdit2, "context.getSharedPrefere…VATE\n            ).edit()");
                                    editorEdit2.clear();
                                    for (Map.Entry entry : map.entrySet()) {
                                        editorEdit2.putLong((String) entry.getKey(), ((Number) entry.getValue()).longValue());
                                        context = context;
                                    }
                                    context3 = context;
                                    editorEdit2.apply();
                                    ArrayList arrayListC = jVar.c(jVar.f10576c);
                                    jVar.f10580g = arrayListC.subList(0, Math.min(arrayListC.size(), i6));
                                } else {
                                    context3 = context;
                                }
                            }
                            result2 = new SceneResult.Builder(key).setResult(SceneResult.ResultType.RESULT_OK);
                            k.l(result2, "{\n                      …                        }");
                            errorType = result2;
                            context2 = context3;
                        } else {
                            context2 = context;
                        }
                        break;
                    case 197450813:
                        if (key.equals("/Finder/Settings/ShowSettingsSuggestions")) {
                            boolean z12 = scene.getValueInt(0) != 0 ? z2 : false;
                            if (t0VarM0 != null) {
                                t0VarM0.m(z12);
                            }
                            errorType = new SceneResult.Builder(key).setResult(SceneResult.ResultType.RESULT_OK);
                            k.l(errorType, "{\n                      …                        }");
                            context2 = context;
                        } else {
                            context2 = context;
                        }
                        break;
                    case 321875965:
                        if (key.equals("/Finder/Settings/ShowSearchHistory")) {
                            boolean z13 = scene.getValueInt(0) != 0 ? z2 : false;
                            if (t0VarM0 != null) {
                                t0VarM0.k(z13);
                            }
                            errorType = new SceneResult.Builder(key).setResult(SceneResult.ResultType.RESULT_OK);
                            k.l(errorType, "{\n                      …                        }");
                            context2 = context;
                        } else {
                            context2 = context;
                        }
                        break;
                    case 998778470:
                        if (key.equals("/Finder/Settings/ShowSuggestedApps")) {
                            boolean z14 = scene.getValueInt(0) != 0 ? z2 : false;
                            if (t0VarM0 != null) {
                                t0VarM0.n(z14);
                            }
                            errorType = new SceneResult.Builder(key).setResult(SceneResult.ResultType.RESULT_OK);
                            k.l(errorType, "{\n                      …                        }");
                            context2 = context;
                        } else {
                            context2 = context;
                        }
                        break;
                    case 1826515721:
                        if (key.equals("/Finder/Settings/ManageApps")) {
                            String value3 = scene.getValue();
                            if (!TextUtils.isEmpty(value3) && (linkedHashMapA = a(value3)) != null) {
                                Set<String> setKeySet = linkedHashMapA.keySet();
                                SharedPreferences.Editor editorEdit3 = context.getSharedPreferences("pref_search_locations", 0).edit();
                                k.l(editorEdit3, "context.getSharedPrefere…)\n                .edit()");
                                for (String str4 : setKeySet) {
                                    Boolean bool = (Boolean) linkedHashMapA.get(str4);
                                    if (bool != null) {
                                        editorEdit3.putBoolean(str4, bool.booleanValue());
                                    }
                                }
                                editorEdit3.apply();
                            }
                            p1 p1Var = (p1) ((t) ((w) EntryPointAccessors.fromApplication(context, w.class))).f12535u0.get();
                            if (p1Var != null) {
                                p1Var.refreshEnabledSearchable();
                            }
                            errorType = new SceneResult.Builder(key).setResult(SceneResult.ResultType.RESULT_OK);
                            k.l(errorType, "{\n                      …                        }");
                            context2 = context;
                        } else {
                            context2 = context;
                        }
                        break;
                    default:
                        context2 = context;
                        break;
                }
                ArrayList arrayList2 = new ArrayList(arrayList.size() + 1);
                arrayList2.addAll(arrayList);
                arrayList2.add(errorType);
                context = context2;
                z2 = true;
                str = null;
            } else {
                context2 = context;
            }
            Log.i(str3, "unknown key : " + key);
            errorType = new SceneResult.Builder(key).setResult(SceneResult.ResultType.RESULT_FAIL).setErrorType(SceneResult.ErrorType.NOT_SUPPORTED);
            k.l(errorType, "{\n                      …                        }");
            ArrayList arrayList3 = new ArrayList(arrayList.size() + 1);
            arrayList3.addAll(arrayList);
            arrayList3.add(errorType);
            context = context2;
            z2 = true;
            str = null;
        }
        return arrayList;
    }
}
