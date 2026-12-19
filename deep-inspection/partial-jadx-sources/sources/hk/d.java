package hk;

import android.content.ContentResolver;
import android.provider.Settings;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class d {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static d f13859d;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HashMap f13860a = new HashMap();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HashMap f13861b = new HashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap f13862c = new HashMap();

    public static d a() {
        if (f13859d == null) {
            f13859d = new d();
        }
        return f13859d;
    }

    public final void b(ContentResolver contentResolver, int i6, String str, float f10) {
        ArrayList arrayList;
        if (i6 == 1) {
            Settings.Global.putFloat(contentResolver, str, f10);
            arrayList = (ArrayList) this.f13860a.get(str);
        } else if (i6 == 2) {
            Settings.System.putFloat(contentResolver, str, f10);
            arrayList = (ArrayList) this.f13861b.get(str);
        } else {
            if (i6 != 3) {
                throw new IllegalArgumentException();
            }
            Settings.Secure.putFloat(contentResolver, str, f10);
            arrayList = (ArrayList) this.f13862c.get(str);
        }
        if (arrayList != null) {
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                ((c) it.next()).dispatchChange(Float.valueOf(f10));
            }
        }
    }

    public final void c(ContentResolver contentResolver, int i6, String str, int i10) {
        ArrayList arrayList;
        if (i6 == 1) {
            Settings.Global.putInt(contentResolver, str, i10);
            arrayList = (ArrayList) this.f13860a.get(str);
        } else if (i6 == 2) {
            Settings.System.putInt(contentResolver, str, i10);
            arrayList = (ArrayList) this.f13861b.get(str);
        } else {
            if (i6 != 3) {
                throw new IllegalArgumentException();
            }
            Settings.Secure.putInt(contentResolver, str, i10);
            arrayList = (ArrayList) this.f13862c.get(str);
        }
        if (arrayList != null) {
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                ((c) it.next()).dispatchChange(Integer.valueOf(i10));
            }
        }
    }

    public final void d(ContentResolver contentResolver, int i6, String str, Class cls, Number number, c cVar) {
        HashMap map;
        float f10;
        int i10;
        if (i6 == 1) {
            map = this.f13860a;
        } else if (i6 == 2) {
            map = this.f13861b;
        } else {
            map = i6 == 3 ? this.f13862c : null;
        }
        if (map != null) {
            ArrayList arrayList = (ArrayList) map.get(str);
            if (arrayList == null) {
                ArrayList arrayList2 = new ArrayList();
                arrayList2.add(cVar);
                map.put(str, arrayList2);
            } else if (!arrayList.contains(cVar)) {
                arrayList.add(cVar);
            }
        }
        if (Integer.class == cls) {
            int iIntValue = ((Integer) number).intValue();
            if (i6 == 1) {
                i10 = Settings.Global.getInt(contentResolver, str, iIntValue);
            } else if (i6 == 2) {
                i10 = Settings.System.getInt(contentResolver, str, iIntValue);
            } else {
                if (i6 != 3) {
                    throw new IllegalArgumentException();
                }
                i10 = Settings.Secure.getInt(contentResolver, str, iIntValue);
            }
            cVar.setSettingValue(Integer.class, Integer.valueOf(i10));
            return;
        }
        if (Float.class == cls) {
            float fFloatValue = ((Float) number).floatValue();
            if (i6 == 1) {
                f10 = Settings.Global.getFloat(contentResolver, str, fFloatValue);
            } else if (i6 == 2) {
                f10 = Settings.System.getFloat(contentResolver, str, fFloatValue);
            } else {
                if (i6 != 3) {
                    throw new IllegalArgumentException();
                }
                f10 = Settings.Secure.getFloat(contentResolver, str, fFloatValue);
            }
            cVar.setSettingValue(Float.class, Float.valueOf(f10));
        }
    }
}
