package fh;

import android.content.Context;
import android.util.JsonReader;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends hh.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final /* synthetic */ int f11229e = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HashMap f11230a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HashMap f11231b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap f11232c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public String f11233d;

    public b() {
        HashMap map = new HashMap();
        this.f11230a = map;
        this.f11231b = new HashMap();
        this.f11232c = new HashMap();
        map.put("getKeyAndDate", new a(this, 4));
        map.put("getRecord", new a(this, 5));
        map.put("putRecord", new a(this, 6));
        map.put("backupPrepare", new a(this, 7));
        map.put("backupComplete", new a(this, 8));
        map.put("restorePrepare", new a(this, 9));
        map.put("restoreComplete", new a(this, 10));
        map.put("deleteRestoreFile", new a(this, 11));
        map.put("completeFile", new a(this, 12));
        map.put("restoreFile", new a(this, 0));
        map.put("checkAndUpdateReuseDB", new a(this, 1));
        map.put("clearReuseFileDB", new a(this, 2));
        map.put("requestCancel", new a(this, 3));
    }

    public static ArrayList d(b bVar, JsonReader jsonReader) {
        String strNextString;
        bVar.getClass();
        ArrayList arrayList = new ArrayList();
        try {
            try {
                jsonReader.beginArray();
                while (jsonReader.hasNext()) {
                    try {
                        if (lh.a.f17099a[jsonReader.peek().ordinal()] != 1) {
                            jsonReader.skipValue();
                            strNextString = null;
                        } else {
                            strNextString = jsonReader.nextString();
                        }
                    } catch (Exception e3) {
                        e3.printStackTrace();
                    }
                    arrayList.add(strNextString);
                }
            } catch (IOException e10) {
                e10.printStackTrace();
            }
            try {
                jsonReader.endArray();
            } catch (IOException e11) {
            }
            return arrayList;
        } finally {
            try {
                jsonReader.endArray();
                jsonReader.close();
            } catch (IOException e12) {
                e12.printStackTrace();
            }
        }
    }

    public static File e(b bVar, Context context) {
        if (bVar.f11233d == null) {
            return context.getFilesDir();
        }
        File file = new File(bVar.f11233d);
        if (!file.exists()) {
            file.mkdirs();
        }
        return file;
    }

    @Override // hh.a
    public final Object a() {
        return null;
    }

    @Override // hh.a
    public final hh.b b(String str) {
        return (hh.b) this.f11230a.get(str);
    }
}
