package f;

import android.content.BroadcastReceiver;
import android.content.IntentFilter;
import android.os.ParcelFileDescriptor;
import android.util.JsonReader;
import android.util.JsonWriter;
import android.util.Log;
import android.util.SparseArray;
import com.samsung.android.rubin.sdk.module.odm.OdmProviderContract;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.util.ArrayList;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public abstract class i0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f9981a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Object f9982b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f9983c;

    public i0() {
        this.f9981a = 1;
        this.f9982b = "MapFactory";
        this.f9983c = new SparseArray();
    }

    public static ArrayList h(JSONObject jSONObject) throws JSONException {
        ArrayList arrayList = new ArrayList();
        JSONArray jSONArray = new JSONArray();
        try {
            jSONArray = jSONObject.getJSONArray("files");
        } catch (JSONException unused) {
        }
        for (int i6 = 0; i6 < jSONArray.length(); i6++) {
            String string = jSONArray.getJSONObject(i6).getString("path");
            ch.c.a("RecordReader", "file path : " + string);
            arrayList.add(new File(string));
        }
        return arrayList;
    }

    public final void a() {
        Object obj = this.f9982b;
        if (((BroadcastReceiver) obj) != null) {
            try {
                ((l0) this.f9983c).f10044q.unregisterReceiver((BroadcastReceiver) obj);
            } catch (IllegalArgumentException unused) {
            }
            this.f9982b = null;
        }
    }

    public final void b() {
        int i6 = this.f9981a;
        Object obj = this.f9983c;
        switch (i6) {
            case 2:
                try {
                    ((JsonReader) this.f9982b).close();
                    ((FileReader) obj).close();
                } catch (IOException e3) {
                    e3.printStackTrace();
                    return;
                }
                break;
            default:
                try {
                    ((JsonWriter) this.f9982b).close();
                    ((FileWriter) obj).close();
                } catch (IOException e10) {
                    e10.printStackTrace();
                }
                break;
        }
    }

    public abstract IntentFilter c();

    public final void d() {
        try {
            Object obj = this.f9982b;
            if (((JsonWriter) obj) != null) {
                ((JsonWriter) obj).endArray();
                ((JsonWriter) this.f9982b).flush();
            }
        } catch (IOException e3) {
            e3.printStackTrace();
        }
    }

    public final Object e(int i6) throws IllegalAccessException {
        Object objNewInstance;
        SparseArray sparseArray = (SparseArray) this.f9983c;
        Object obj = sparseArray.get(i6);
        if (obj != null) {
            return obj;
        }
        try {
            Class<?> cls = Class.forName(g() + i6);
            objNewInstance = cls.getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
            try {
                String str = (String) this.f9982b;
                String str2 = "createPairMap mapClass:" + cls + ", mapClassInstance:" + objNewInstance;
                gi.k.m(str, "TAG");
                gi.k.m(str2, OdmProviderContract.WorkHistory.COLUMN_LOG);
                Log.i(str, str2);
            } catch (ClassNotFoundException e3) {
                e = e3;
                String str3 = (String) this.f9982b;
                String str4 = "createPairMap() " + e.getMessage();
                gi.k.m(str3, "TAG");
                gi.k.m(str4, OdmProviderContract.WorkHistory.COLUMN_LOG);
                Log.i(str3, str4);
            } catch (InstantiationException e10) {
                e = e10;
                String str5 = (String) this.f9982b;
                String str6 = "createPairMap() " + e.getMessage();
                gi.k.m(str5, "TAG");
                gi.k.m(str6, OdmProviderContract.WorkHistory.COLUMN_LOG);
                Log.i(str5, str6);
            } catch (InvocationTargetException e11) {
                e = e11;
                String str7 = (String) this.f9982b;
                String str8 = "createPairMap() " + e.getMessage();
                gi.k.m(str7, "TAG");
                gi.k.m(str8, OdmProviderContract.WorkHistory.COLUMN_LOG);
                Log.i(str7, str8);
            }
        } catch (ClassNotFoundException e12) {
            e = e12;
            objNewInstance = null;
        } catch (InstantiationException e13) {
            e = e13;
            objNewInstance = null;
        } catch (InvocationTargetException e14) {
            e = e14;
            objNewInstance = null;
        }
        Object obj2 = objNewInstance != null ? objNewInstance : null;
        if (obj2 == null) {
            return null;
        }
        sparseArray.append(i6, obj2);
        return obj2;
    }

    public abstract int f();

    public abstract String g();

    public abstract void i();

    public final void j() {
        a();
        IntentFilter intentFilterC = c();
        if (intentFilterC == null || intentFilterC.countActions() == 0) {
            return;
        }
        if (((BroadcastReceiver) this.f9982b) == null) {
            this.f9982b = new h0(0, this);
        }
        ((l0) this.f9983c).f10044q.registerReceiver((BroadcastReceiver) this.f9982b, intentFilterC);
    }

    public final void k() {
        switch (this.f9981a) {
            case 2:
                Object obj = this.f9982b;
                if (((JsonReader) obj) != null) {
                    try {
                        ((JsonReader) obj).beginArray();
                    } catch (IOException e3) {
                        e3.printStackTrace();
                    }
                }
                break;
            default:
                Object obj2 = this.f9982b;
                if (((JsonWriter) obj2) != null) {
                    try {
                        ((JsonWriter) obj2).beginArray();
                    } catch (IOException e10) {
                        e10.printStackTrace();
                        return;
                    }
                }
                break;
        }
    }

    public i0(ParcelFileDescriptor parcelFileDescriptor, int i6) {
        this.f9981a = i6;
        if (i6 != 3) {
            FileReader fileReader = new FileReader(parcelFileDescriptor.getFileDescriptor());
            this.f9983c = fileReader;
            this.f9982b = new JsonReader(fileReader);
        } else {
            FileWriter fileWriter = new FileWriter(parcelFileDescriptor.getFileDescriptor());
            this.f9983c = fileWriter;
            this.f9982b = new JsonWriter(fileWriter);
        }
    }

    public i0(l0 l0Var) {
        this.f9981a = 0;
        this.f9983c = l0Var;
    }
}
