package com.samsung.app.honeyspace.edge.routine;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.Binder;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.Log;
import com.sec.android.app.launcher.R;
import ie.c0;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import wk.a;
import wk.g;
import yj.b;

/* JADX INFO: loaded from: classes2.dex */
public class EdgePanelRoutineProvider extends ContentProvider {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final /* synthetic */ int f8048h = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Handler f8049e;

    public static ArrayList c(Context context, ArrayList arrayList) {
        ArrayList<b> arrayList2;
        if (!arrayList.isEmpty() && context != null) {
            try {
                g gVarD = a.d(context);
                if (gVarD == null) {
                    arrayList2 = new ArrayList();
                } else {
                    gVarD.f();
                    arrayList2 = gVarD.c(1);
                }
            } catch (IllegalArgumentException | IllegalStateException e3) {
                Log.e("Edge.EdgePanelRoutineProvider", "getAvailablePanel " + e3.toString());
                arrayList2 = new ArrayList();
            }
            if (arrayList2.isEmpty()) {
                return new ArrayList();
            }
            ArrayList arrayList3 = new ArrayList();
            for (int i6 = 0; i6 < arrayList.size(); i6++) {
                for (b bVar : arrayList2) {
                    if (TextUtils.equals(bVar.a(), (CharSequence) arrayList.get(i6))) {
                        arrayList3.add(bVar);
                        break;
                    }
                }
            }
            return arrayList3.isEmpty() ? new ArrayList() : arrayList3;
        }
        return new ArrayList();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:29:0x0060  */
    @Override // android.content.ContentProvider
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public final Bundle call(String str, String str2, Bundle bundle) {
        byte b3;
        String string;
        String string2;
        int i6;
        Binder.clearCallingIdentity();
        Bundle bundle2 = new Bundle();
        str.getClass();
        switch (str) {
            case "getLabelParam":
                b3 = 0;
                break;
            case "getSDKVersionCode":
                b3 = 1;
                break;
            case "getCurrentParam":
                b3 = 2;
                break;
            case "onAct":
                b3 = 3;
                break;
            case "isSupport":
                b3 = 4;
                break;
            case "isValid":
                b3 = 5;
                break;
            default:
                b3 = -1;
                break;
        }
        String str3 = "0";
        if (b3 == 0) {
            String string3 = bundle.getString("tag");
            String string4 = bundle.getString("param");
            bundle.getBoolean("is_negative");
            Log.i("Edge.EdgePanelRoutineProvider", string3 + " " + string4);
            if (TextUtils.isEmpty(string4)) {
                string2 = null;
            } else {
                String[] strArrSplit = string4.split(";");
                if (TextUtils.equals(strArrSplit[0], "0")) {
                    string2 = getContext().getString(R.string.settings_off);
                } else if (string4.length() <= 1) {
                    string2 = getContext().getString(R.string.edge_settings_on);
                } else {
                    StringBuilder sb2 = new StringBuilder();
                    sb2.append(getContext().getText(R.string.edge_settings_on));
                    sb2.append(" : ");
                    ArrayList arrayList = new ArrayList(Arrays.asList(strArrSplit));
                    arrayList.remove(0);
                    ArrayList arrayListC = c(getContext(), arrayList);
                    arrayList.clear();
                    Iterator it = arrayListC.iterator();
                    while (it.hasNext()) {
                        arrayList.add(((b) it.next()).f26156n);
                    }
                    Context context = getContext();
                    if (arrayList.isEmpty()) {
                        string = context.getString(R.string.not_assigned);
                    } else if (arrayList.size() == 1) {
                        string = (String) arrayList.get(0);
                    } else {
                        string = arrayList.size() == 2 ? context.getString(R.string.launch_app_enabled_label_two_apps, arrayList.get(0), arrayList.get(1)) : context.getResources().getQuantityString(R.plurals.plurals_routine_launch_panel_text, arrayList.size() - 2, arrayList.get(0), arrayList.get(1), Integer.valueOf(arrayList.size() - 2));
                    }
                    sb2.append(string);
                    string2 = sb2.toString();
                }
            }
            bundle2.putString("label_params", string2);
            return bundle2;
        }
        if (b3 == 1) {
            bundle.getString("tag");
            bundle2.putString("return", String.valueOf(20000));
            return bundle2;
        }
        if (b3 == 2) {
            String string5 = bundle.getString("tag");
            if (zn.a.I(getContext())) {
                str3 = "1;" + zn.a.v(getContext());
            }
            Log.i("Edge.EdgePanelRoutineProvider", "getCurrentParam : " + string5 + ", " + str3);
            bundle2.putString("return", str3);
            return bundle2;
        }
        if (b3 != 3) {
            if (b3 == 4) {
                bundle.getString("tag");
                bundle2.putString("return", String.valueOf(xj.a.f25722h ? 1 : -1));
                return bundle2;
            }
            if (b3 != 5) {
                return super.call(str, str2, bundle);
            }
            bundle.getString("tag");
            bundle.getString("param");
            bundle.getBoolean("is_negative");
            bundle2.putString("return", String.valueOf(0));
            return bundle2;
        }
        String string6 = bundle.getString("tag");
        String string7 = bundle.getString("param");
        bundle.getBoolean("is_negative");
        bundle.getBoolean("is_recovery");
        if (bundle.getStringArrayList("all_param") != null) {
            bundle2.putString("return", String.valueOf(1));
        } else {
            Log.i("Edge.EdgePanelRoutineProvider", "onAct : " + string6 + ", " + string7);
            if (zn.a.H(getContext())) {
                i6 = -3;
            } else if (zn.a.K(getContext())) {
                i6 = -4;
            } else {
                this.f8049e.post(new c0(9, this, string7));
                i6 = 0;
            }
            bundle2.putString("return", String.valueOf(i6));
        }
        return bundle2;
    }

    @Override // android.content.ContentProvider
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public final int delete(Uri uri, String str, String[] strArr) {
        return 0;
    }

    @Override // android.content.ContentProvider
    /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
    public final String getType(Uri uri) {
        return null;
    }

    @Override // android.content.ContentProvider
    /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
    public final Uri insert(Uri uri, ContentValues contentValues) {
        return null;
    }

    public final boolean f() {
        return true;
    }

    @Override // android.content.ContentProvider
    /* JADX INFO: renamed from: g, reason: merged with bridge method [inline-methods] */
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        return null;
    }

    @Override // android.content.ContentProvider
    /* JADX INFO: renamed from: h, reason: merged with bridge method [inline-methods] */
    public final int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        return 0;
    }

    @Override // android.content.ContentProvider
    public final boolean onCreate() {
        f();
        this.f8049e = new Handler(Looper.getMainLooper());
        return true;
    }
}
