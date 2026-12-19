package com.samsung.app.honeyspace.edge.backup;

import android.content.ContentResolver;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.XmlResourceParser;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.Log;
import com.sec.android.app.launcher.R;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import org.xmlpull.v1.XmlPullParserException;
import y0.w;

/* JADX INFO: loaded from: classes2.dex */
public final class a {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static a f7808k;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f7809a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HashMap f7810b = new HashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap f7811c = new HashMap();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final HashMap f7812d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f7813e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f7814f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f7815g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f7816h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f7817i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public String f7818j;

    public a(Context context) {
        HashMap map = new HashMap();
        this.f7812d = map;
        this.f7813e = false;
        this.f7814f = false;
        this.f7815g = 0;
        this.f7816h = 0;
        this.f7809a = context;
        map.put("edge_enable", "INT_SECURE");
        map.put("edge_handle_transparency", "INT_SECURE");
        map.put("edge_handle_size_percent", "FLOAT_SECURE");
    }

    public static void a(String str, HashMap map) {
        if (TextUtils.isEmpty(str)) {
            Log.e("Edge.BRUtils", "addReplcaedMap: value is empty. -" + str);
            return;
        }
        String[] strArrSplit = str.split(",");
        if (strArrSplit.length < 2 || TextUtils.isEmpty(strArrSplit[0]) || TextUtils.isEmpty(strArrSplit[1])) {
            Log.e("Edge.BRUtils", "addReplcaedMap: value is wrong. - ".concat(str));
        } else {
            map.put(strArrSplit[0], strArrSplit[1]);
        }
    }

    public static synchronized a b(Context context) {
        if (f7808k == null) {
            f7808k = new a(context);
        }
        return f7808k;
    }

    public final ArrayList c(int i6) {
        wk.g gVarD = wk.a.d(this.f7809a);
        return gVarD != null ? gVarD.c(i6) : new ArrayList();
    }

    public final void d(String str, HashMap map) {
        try {
            XmlResourceParser xml = this.f7809a.getResources().getXml(R.xml.edge_config);
            if (xml == null) {
                return;
            }
            xml.next();
            for (int eventType = xml.getEventType(); eventType != 1; eventType = xml.next()) {
                String name = xml.getName();
                if (eventType == 2 && str.equals(name)) {
                    a(xml.getAttributeValue(null, "value"), map);
                }
            }
        } catch (IOException | XmlPullParserException e3) {
            Log.e("Edge.BRUtils", e3.getMessage());
        }
    }

    public final boolean e(File file, boolean z2) {
        g gVar = new g(file);
        if (!z2) {
            return false;
        }
        Context context = this.f7809a;
        ContentResolver contentResolver = context.getContentResolver();
        w wVar = gVar.f7844i;
        Settings.Secure.putInt(contentResolver, "edge_enable", wVar.f25894a);
        Settings.System.putInt(context.getContentResolver(), "active_edge_area", wVar.f25895b);
        Settings.System.putInt(context.getContentResolver(), "split_view_by_tapping", 1);
        this.f7813e = true;
        this.f7814f = true;
        return true;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:110:0x01b6  */
    public final boolean f(File file, boolean z2) {
        boolean z3;
        float f10;
        byte b3;
        ArrayList<c> arrayList = new d(file).f7835j;
        if (!z2) {
            return false;
        }
        Iterator it = arrayList.iterator();
        while (true) {
            if (!it.hasNext()) {
                z3 = true;
                break;
            }
            c cVar = (c) it.next();
            String str = cVar.f7831c;
            String str2 = cVar.f7829a;
            String str3 = cVar.f7830b;
            if (str2 == null || str == null || str3 == null) {
                Log.i("Edge.BRUtils", str2 + " " + str + " " + str3);
                z3 = false;
                break;
            }
            if (str.equals("INT_SEP_VERSION")) {
                this.f7815g = Integer.parseInt(str3);
            } else if (str.equals("INT_DEVICE")) {
                this.f7816h = Integer.parseInt(str3);
            }
        }
        if (!z3) {
            return false;
        }
        int i6 = this.f7815g;
        if (i6 == 0) {
            f10 = 0.0f;
        } else {
            try {
                f10 = Float.parseFloat(((i6 - 90000) / 10000) + "." + ((i6 % 10000) / 100));
            } catch (Exception e3) {
                e3.printStackTrace();
                f10 = 0.0f;
            }
        }
        Log.i("Edge.BRUtils", "Old oneUI version : " + f10 + ", Old device type : " + this.f7816h);
        if (f10 < 2.5d && (xj.a.f25724j || xj.a.f25726l)) {
            return false;
        }
        this.f7813e = false;
        this.f7814f = false;
        d("replaced_component", this.f7810b);
        d("replaced_package", this.f7811c);
        for (c cVar2 : arrayList) {
            String str4 = cVar2.f7831c;
            String str5 = cVar2.f7829a;
            String str6 = cVar2.f7830b;
            if (str5 == null || str4 == null || str6 == null) {
                Log.i("Edge.BRUtils", str5 + " " + str4 + " " + str6);
                return false;
            }
            if (str5.equals("edge_handle_size_percent")) {
                this.f7813e = true;
            } else if (str5.equals("edge_handler_position_percent")) {
                this.f7814f = true;
            }
            HashMap map = this.f7812d;
            if (map.containsKey(str5) && (str4 = (String) map.get(str5)) == null) {
                return false;
            }
            switch (str4) {
                case "FLOAT_GLOBAL":
                    b3 = 0;
                    break;
                case "BOOLEAN_SHARED_PREFERENCE":
                    b3 = 1;
                    break;
                case "FLOAT_SECURE":
                    b3 = 2;
                    break;
                case "FLOAT_SYSTEM":
                    b3 = 3;
                    break;
                case "INT_SHARED_PREFERENCE":
                    b3 = 4;
                    break;
                case "PANEL_CLASS_LIST":
                    b3 = 5;
                    break;
                case "INT_GLOBAL":
                    b3 = 6;
                    break;
                case "SECURITY_SHARED_PREFERENCE":
                    b3 = 7;
                    break;
                case "INT_SECURE":
                    b3 = 8;
                    break;
                case "INT_SYSTEM":
                    b3 = 9;
                    break;
                case "STRING_GLOBAL":
                    b3 = 10;
                    break;
                case "STRING_SYSTEM":
                    b3 = 11;
                    break;
                default:
                    b3 = -1;
                    break;
            }
            Context context = this.f7809a;
            switch (b3) {
                case 0:
                    Settings.Global.putFloat(context.getContentResolver(), str5, Float.parseFloat(str6));
                    break;
                case 1:
                    SharedPreferences.Editor editorEdit = context.getSharedPreferences("cocktailbar_shared_prefs", 0).edit();
                    editorEdit.putBoolean(str5, Boolean.parseBoolean(str6));
                    editorEdit.commit();
                    break;
                case 2:
                    Settings.Secure.putFloat(context.getContentResolver(), str5, Float.parseFloat(str6));
                    break;
                case 3:
                    Settings.System.putFloat(context.getContentResolver(), str5, Float.parseFloat(str6));
                    break;
                case 4:
                    SharedPreferences.Editor editorEdit2 = context.getSharedPreferences("cocktailbar_shared_prefs", 0).edit();
                    editorEdit2.putInt(str5, Integer.parseInt(str6));
                    editorEdit2.commit();
                    break;
                case 5:
                    this.f7817i = str6;
                    break;
                case 6:
                    Settings.Global.putInt(context.getContentResolver(), str5, Integer.parseInt(str6));
                    break;
                case 7:
                    this.f7818j = str6;
                    break;
                case 8:
                    Settings.Secure.putInt(context.getContentResolver(), str5, Integer.parseInt(str6));
                    break;
                case 9:
                    Settings.System.putInt(context.getContentResolver(), str5, Integer.parseInt(str6));
                    break;
                case 10:
                    Settings.Global.putString(context.getContentResolver(), str5, str6);
                    break;
                case 11:
                    Settings.System.putString(context.getContentResolver(), str5, str6);
                    break;
            }
            Log.i("Edge.BRUtils", str5 + " " + str6);
        }
        return true;
    }
}
