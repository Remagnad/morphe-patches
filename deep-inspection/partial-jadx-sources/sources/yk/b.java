package yk;

import android.content.Context;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.net.Uri;
import android.os.AsyncTask;
import android.util.Log;
import cl.d;
import com.honeyspace.ui.common.widget.WidgetSearchProvider;
import com.samsung.app.honeyspace.edge.CocktailBarService;
import hk.t;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import java.util.Map;
import k9.c;
import n0.f;
import wk.i;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends AsyncTask {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Uri f26165d = Uri.parse("content://com.samsung.android.app.cocktailbarservice.settings.EdgeSettingProvider/handler_long_press");

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Uri f26166e = Uri.parse("content://com.samsung.android.app.cocktailbarservice.settings.EdgeSettingProvider/handler_vibration");

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final Uri f26167f = Uri.parse("content://com.samsung.android.app.cocktailbarservice.settings.EdgeSettingProvider/handler_recently_used_color");

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final Uri f26168g = Uri.parse("content://com.samsung.android.app.cocktailbarservice.settings.EdgeSettingProvider/handler_color");

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final Uri f26169h = Uri.parse("content://com.samsung.android.app.cocktailbarservice.settings.EdgeSettingProvider/handler_color_index");

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final Uri f26170i = Uri.parse("content://com.samsung.android.app.cocktailbarservice.settings.EdgeSettingProvider/handler_width_key");

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final Uri f26171j = Uri.parse("content://com.samsung.android.app.cocktailbarservice.settings.EdgeSettingProvider/edge_handle_setting_value_key");

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final Uri f26172k = Uri.parse("content://com.samsung.android.app.cocktailbarservice.settings.EdgeSettingProvider/paenl_security_enabled_key");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public WeakReference f26173a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public f f26174b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap f26175c;

    public b(Context context) {
        HashMap map = new HashMap();
        this.f26175c = map;
        this.f26173a = new WeakReference(context);
        map.put("com.samsung.android.app.appsedge", WidgetSearchProvider.LAUNCHER_PACKAGE);
    }

    public final void a() {
        this.f26173a.clear();
        this.f26173a = null;
    }

    /* JADX WARN: Code duplicated, block: B:106:0x014e A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:107:0x0150  */
    /* JADX WARN: Code duplicated, block: B:123:0x0185 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:124:0x0187  */
    /* JADX WARN: Code duplicated, block: B:20:0x0044 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:21:0x0046  */
    /* JADX WARN: Code duplicated, block: B:43:0x0087 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:44:0x0089  */
    /* JADX WARN: Code duplicated, block: B:87:0x0114 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:88:0x0116  */
    @Override // android.os.AsyncTask
    public final Object doInBackground(Object[] objArr) {
        int i6;
        int i10;
        int[] iArr;
        int i11;
        int i12;
        int i13;
        Context context = (Context) this.f26173a.get();
        if (isCancelled() || context == null) {
            return Boolean.FALSE;
        }
        Cursor cursorQuery = context.getContentResolver().query(f26165d, null, null, null, null);
        if (cursorQuery != null) {
            try {
                if (cursorQuery.getCount() == 0 || !cursorQuery.moveToFirst()) {
                    if (cursorQuery != null) {
                        cursorQuery.close();
                    }
                    i6 = -1;
                } else {
                    i6 = cursorQuery.getInt(0);
                    cursorQuery.close();
                }
            } catch (Throwable th2) {
                try {
                    cursorQuery.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        } else {
            if (cursorQuery != null) {
                cursorQuery.close();
            }
            i6 = -1;
        }
        if (i6 == -1) {
            return Boolean.FALSE;
        }
        c.H0(context, i6 == 1);
        Cursor cursorQuery2 = context.getContentResolver().query(f26166e, null, null, null, null);
        if (cursorQuery2 != null) {
            try {
                if (cursorQuery2.getCount() == 0 || !cursorQuery2.moveToFirst()) {
                    if (cursorQuery2 != null) {
                        cursorQuery2.close();
                    }
                    i10 = -1;
                } else {
                    i10 = cursorQuery2.getInt(0);
                    cursorQuery2.close();
                }
            } catch (Throwable th4) {
                try {
                    cursorQuery2.close();
                } catch (Throwable th5) {
                    th4.addSuppressed(th5);
                }
                throw th4;
            }
        } else {
            if (cursorQuery2 != null) {
                cursorQuery2.close();
            }
            i10 = -1;
        }
        if (i10 == -1) {
            return Boolean.FALSE;
        }
        c.L0(context, i10 == 1);
        Cursor cursorQuery3 = context.getContentResolver().query(f26167f, null, null, null, null);
        if (cursorQuery3 != null) {
            try {
                iArr = new int[cursorQuery3.getCount()];
                int i14 = 0;
                while (cursorQuery3.moveToNext()) {
                    int i15 = i14 + 1;
                    iArr[i14] = cursorQuery3.getInt(0);
                    i14 = i15;
                }
                cursorQuery3.close();
            } catch (Throwable th6) {
                try {
                    cursorQuery3.close();
                } catch (Throwable th7) {
                    th6.addSuppressed(th7);
                }
                throw th6;
            }
        } else {
            if (cursorQuery3 != null) {
                cursorQuery3.close();
            }
            iArr = new int[0];
        }
        if (iArr.length > 0) {
            for (int i16 : iArr) {
                t.f(context, i16);
            }
        }
        Cursor cursorQuery4 = context.getContentResolver().query(f26169h, null, null, null, null);
        if (cursorQuery4 != null) {
            try {
                if (cursorQuery4.getCount() == 0 || !cursorQuery4.moveToFirst()) {
                    if (cursorQuery4 != null) {
                        cursorQuery4.close();
                    }
                    i11 = 0;
                } else {
                    i11 = cursorQuery4.getInt(0);
                    cursorQuery4.close();
                }
            } catch (Throwable th8) {
                try {
                    cursorQuery4.close();
                } catch (Throwable th9) {
                    th8.addSuppressed(th9);
                }
                throw th8;
            }
        } else {
            if (cursorQuery4 != null) {
                cursorQuery4.close();
            }
            i11 = 0;
        }
        if (i11 == -1) {
            return Boolean.FALSE;
        }
        Cursor cursorQuery5 = context.getContentResolver().query(f26168g, null, null, null, null);
        if (cursorQuery5 != null) {
            try {
                if (cursorQuery5.getCount() == 0 || !cursorQuery5.moveToFirst()) {
                    if (cursorQuery5 != null) {
                        cursorQuery5.close();
                    }
                    i12 = 0;
                } else {
                    i12 = cursorQuery5.getInt(0);
                    cursorQuery5.close();
                }
            } catch (Throwable th10) {
                try {
                    cursorQuery5.close();
                } catch (Throwable th11) {
                    th10.addSuppressed(th11);
                }
                throw th10;
            }
        } else {
            if (cursorQuery5 != null) {
                cursorQuery5.close();
            }
            i12 = 0;
        }
        t.e(context, i11, i12);
        Cursor cursorQuery6 = context.getContentResolver().query(f26170i, null, null, null, null);
        if (cursorQuery6 != null) {
            try {
                if (cursorQuery6.getCount() == 0 || !cursorQuery6.moveToFirst()) {
                    if (cursorQuery6 != null) {
                        cursorQuery6.close();
                    }
                    i13 = 0;
                } else {
                    i13 = cursorQuery6.getInt(0);
                    cursorQuery6.close();
                }
            } catch (Throwable th12) {
                try {
                    cursorQuery6.close();
                } catch (Throwable th13) {
                    th12.addSuppressed(th13);
                }
                throw th12;
            }
        } else {
            if (cursorQuery6 != null) {
                cursorQuery6.close();
            }
            i13 = 0;
        }
        if (i13 == -1) {
            return Boolean.FALSE;
        }
        c.M0(context, i13);
        SharedPreferences.Editor editorEdit = context.getSharedPreferences("security_panel_shared_prefs", 0).edit();
        HashMap map = new HashMap();
        Cursor cursorQuery7 = context.getContentResolver().query(f26172k, null, null, null, null);
        if (cursorQuery7 != null) {
            try {
                if (cursorQuery7.getCount() > 0) {
                    cursorQuery7.moveToFirst();
                    do {
                        map.put(cursorQuery7.getString(0), Boolean.valueOf(Boolean.parseBoolean(cursorQuery7.getString(1))));
                    } while (cursorQuery7.moveToNext());
                }
            } catch (Throwable th14) {
                try {
                    cursorQuery7.close();
                } catch (Throwable th15) {
                    th14.addSuppressed(th15);
                }
                throw th14;
            }
        }
        if (cursorQuery7 != null) {
            cursorQuery7.close();
        }
        for (Map.Entry entry : map.entrySet()) {
            String str = (String) entry.getKey();
            HashMap map2 = this.f26175c;
            if (map2.containsKey(str)) {
                str = (String) map2.get(str);
            }
            editorEdit.putBoolean(str, ((Boolean) entry.getValue()).booleanValue());
        }
        editorEdit.apply();
        return Boolean.TRUE;
    }

    @Override // android.os.AsyncTask
    public final void onPostExecute(Object obj) {
        f fVar;
        Boolean bool = (Boolean) obj;
        Log.i("Edge.SettingMigrationTask", "onPostExecute");
        super.onPostExecute(bool);
        if (!bool.booleanValue() || (fVar = this.f26174b) == null) {
            return;
        }
        CocktailBarService cocktailBarService = (CocktailBarService) fVar.f17989h;
        boolean z2 = CocktailBarService.f7674p;
        i iVarE = wk.a.e(cocktailBarService.getContext());
        Context context = iVarE.f25090a;
        if (uh.a.f24092k == null) {
            uh.a.f24092k = context.getSharedPreferences("security_panel_shared_prefs", 0);
        }
        for (Map.Entry<String, ?> entry : uh.a.f24092k.getAll().entrySet()) {
            d dVarF = iVarE.f(entry.getKey());
            if (dVarF != null) {
                dVarF.f4651n = ((Boolean) entry.getValue()).booleanValue();
            }
        }
    }

    @Override // android.os.AsyncTask
    public final void onPreExecute() {
        Log.i("Edge.SettingMigrationTask", "onPreExecute");
        super.onPreExecute();
    }
}
