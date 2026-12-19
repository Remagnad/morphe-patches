package hk;

import android.content.ContentResolver;
import android.content.Context;
import android.content.SharedPreferences;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.Log;

/* JADX INFO: loaded from: classes2.dex */
public abstract class t {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final r f13911a = new r();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static SharedPreferences f13912b = null;

    public static int a(Context context) {
        int i6 = c(context).getInt("edge_handler_color_index", 0);
        if (i6 == 10) {
            return b(context);
        }
        r rVar = f13911a;
        if (i6 > 0 && i6 <= d()) {
            return ((s) rVar.get(i6 - 1)).f13908a;
        }
        Log.e("Edge.HandleColorUtils", "Wrong default color index");
        int i10 = ((s) rVar.get(11 < d() ? 11 : 0)).f13908a;
        e(context, 12, i10);
        return i10;
    }

    public static int b(Context context) {
        int iIntValue;
        SharedPreferences sharedPreferencesC = c(context);
        ContentResolver contentResolver = context.getContentResolver();
        k kVar = l.f13898a;
        String str = xj.b.f25739a;
        String strO = hi.a.o("ril.product_code", "none");
        boolean zIsEmpty = TextUtils.isEmpty(strO);
        k kVar2 = l.f13898a;
        if (!zIsEmpty && strO.length() > 10) {
            try {
                String lowerCase = strO.substring(8, 10).toLowerCase();
                if (kVar2.containsKey(lowerCase)) {
                    iIntValue = ((Integer) kVar2.get(lowerCase)).intValue();
                }
            } catch (IndexOutOfBoundsException unused) {
                Log.e("Edge.DeviceColorMonitor", "IndexOutOfBoundsException occurred on getDeviceColorCodeFromSystemProperty");
            }
            return sharedPreferencesC.getInt("edge_handler_custom_color", iIntValue);
        }
        Log.e("Edge.DeviceColorMonitor", "getDeviceCMFColorIndex setttingDB : " + Settings.System.getString(contentResolver, "cmf_color_code"));
        Log.e("Edge.DeviceColorMonitor", "getDeviceCMFColorIndex not existed color");
        iIntValue = ((Integer) kVar2.get("zk")).intValue();
        return sharedPreferencesC.getInt("edge_handler_custom_color", iIntValue);
    }

    public static SharedPreferences c(Context context) {
        if (f13912b == null) {
            f13912b = context.getSharedPreferences("cocktailbar_shared_prefs", 0);
        }
        return f13912b;
    }

    public static int d() {
        return f13911a.size();
    }

    public static void e(Context context, int i6, int i10) {
        SharedPreferences.Editor editorEdit = c(context).edit();
        if (i6 == 10) {
            editorEdit.putInt("edge_handler_custom_color", i10);
        }
        editorEdit.putInt("edge_handler_color_index", i6);
        editorEdit.apply();
    }

    public static void f(Context context, int i6) {
        SharedPreferences sharedPreferencesC = c(context);
        SharedPreferences.Editor editorEdit = sharedPreferencesC.edit();
        StringBuilder sb2 = new StringBuilder();
        String string = sharedPreferencesC.getString("edge_handler_recently_used_color", null);
        if (string == null || string.isEmpty()) {
            editorEdit.putString("edge_handler_recently_used_color", i6 + ";");
        } else {
            String[] strArrSplit = string.split(";");
            int iMin = Math.min(strArrSplit.length, 6);
            for (int i10 = 0; i10 < iMin; i10++) {
                if (!strArrSplit[i10].equals(Integer.toString(i6))) {
                    sb2.append(strArrSplit[i10]);
                    sb2.append(";");
                }
            }
            sb2.insert(0, i6 + ";");
            editorEdit.putString("edge_handler_recently_used_color", sb2.toString());
        }
        editorEdit.apply();
    }
}
