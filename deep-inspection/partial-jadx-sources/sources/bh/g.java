package bh;

import android.content.Context;
import android.os.Bundle;
import android.os.ParcelFileDescriptor;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import org.json.JSONException;

/* JADX INFO: loaded from: classes2.dex */
public final class g implements hh.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f3815a;

    @Override // hh.b
    public final Bundle a(Context context, Object obj, String str, Bundle bundle) {
        boolean z2 = false;
        z2 = false;
        z2 = false;
        Object obj2 = null;
        switch (this.f3815a) {
            case 0:
                int i6 = h.f3816b;
                ch.c.c("h", "[" + str + "] Sync Prepare");
                throw null;
            case 1:
                int i10 = h.f3816b;
                ch.c.c("h", "[" + str + "] GET_LOCAL_CHANGES");
                throw null;
            case 2:
                int i11 = h.f3816b;
                ch.c.c("h", "[" + str + "] UPLOAD");
                Bundle bundle2 = new Bundle();
                ParcelFileDescriptor parcelFileDescriptor = (ParcelFileDescriptor) bundle.getParcelable("record_pfd");
                String[] stringArray = bundle.getStringArray("record_id");
                String[] stringArray2 = bundle.getStringArray("local_id");
                if (stringArray != null && stringArray2 != null && parcelFileDescriptor != null) {
                    e eVar = new e(parcelFileDescriptor);
                    try {
                        try {
                            eVar.k();
                            HashMap map = new HashMap();
                            ArrayList arrayList = new ArrayList();
                            int length = stringArray2.length;
                            for (int i12 = 0; i12 < length; i12++) {
                                map.put(stringArray2[i12], stringArray[i12]);
                                arrayList.add(stringArray2[i12]);
                            }
                            throw null;
                        } catch (Exception e3) {
                            int i13 = h.f3816b;
                            ch.c.b("h", "UPLOAD parsing error : " + e3.getMessage(), null);
                            try {
                                eVar.d();
                                eVar.b();
                                break;
                            } catch (Exception e10) {
                                int i14 = h.f3816b;
                                ch.c.b("h", "UPLOAD error : " + e10.getMessage(), null);
                            }
                            z2 = true;
                            bundle2.putBoolean("is_success", z2);
                            return bundle2;
                        }
                    } catch (Throwable th2) {
                        try {
                            eVar.d();
                            eVar.b();
                            break;
                        } catch (Exception e11) {
                            int i15 = h.f3816b;
                            ch.c.b("h", "UPLOAD error : " + e11.getMessage(), null);
                        }
                        throw th2;
                    }
                }
                bundle2.putBoolean("is_success", z2);
                return bundle2;
            case 3:
                int i16 = h.f3816b;
                ch.c.c("h", "[" + str + "] DOWNLOAD");
                Bundle bundle3 = new Bundle();
                ParcelFileDescriptor parcelFileDescriptor2 = (ParcelFileDescriptor) bundle.getParcelable("record_pfd");
                new ArrayList();
                i iVar = new i(parcelFileDescriptor2);
                iVar.k();
                try {
                    try {
                        iVar.l();
                        throw null;
                    } catch (Throwable th3) {
                        iVar.b();
                        throw th3;
                    }
                } catch (IOException | JSONException e12) {
                    int i17 = h.f3816b;
                    ch.c.c("h", "[" + str + "] DOWNLOAD " + e12);
                    iVar.b();
                    bundle3.putBoolean("is_success", false);
                    return bundle3;
                }
            case 4:
                int i18 = h.f3816b;
                ch.c.c("h", "[" + str + "] DELETE");
                new Bundle();
                String[] stringArray3 = bundle.getStringArray("record_id");
                ArrayList arrayList2 = new ArrayList();
                for (String str2 : stringArray3) {
                    arrayList2.add(new qh.a(new qh.a(str2, null, 0L, "delete"), obj2));
                }
                throw null;
            case 5:
                int i19 = h.f3816b;
                ch.c.c("h", "[" + str + "] UPLOAD_COMPLETE");
                Bundle bundle4 = new Bundle();
                String[] stringArray4 = bundle.getStringArray("record_id");
                String[] stringArray5 = bundle.getStringArray("local_id");
                ArrayList arrayList3 = new ArrayList();
                if (stringArray4 == null || stringArray5 == null || stringArray4.length <= 0) {
                    bundle4.putBoolean("is_success", false);
                    return bundle4;
                }
                arrayList3.add(new qh.a(new qh.a(stringArray4[0], stringArray5[0], 0L, "uploadComplete"), obj2));
                throw null;
            default:
                int i20 = h.f3816b;
                ch.c.c("h", "[" + str + "] FINISH");
                new Bundle();
                throw null;
        }
    }
}
