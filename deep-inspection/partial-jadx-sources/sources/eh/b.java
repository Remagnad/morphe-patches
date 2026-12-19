package eh;

import android.content.Context;
import android.os.Bundle;
import android.os.ParcelFileDescriptor;
import android.support.v4.media.e;
import android.util.JsonWriter;
import com.honeyspace.common.log.LoggingConstants;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.Iterator;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements hh.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f9835a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ c f9836b;

    public /* synthetic */ b(c cVar, int i6) {
        this.f9835a = i6;
        this.f9836b = cVar;
    }

    @Override // hh.b
    public final Bundle a(Context context, Object obj, String str, Bundle bundle) throws Throwable {
        Throwable th2;
        int i6 = this.f9835a;
        c cVar = this.f9836b;
        a aVar = null;
        switch (i6) {
            case 0:
                int i10 = c.f9837c;
                ch.c.c("c", "[" + str + "] TRANSACTION_END");
                Bundle bundle2 = new Bundle();
                try {
                    String string = bundle.getString("record");
                    String string2 = bundle.getString("id");
                    if (string != null) {
                        new JSONObject(string);
                    }
                    e.w(obj);
                    k9.c.u0(string2);
                    throw null;
                } catch (UnsupportedEncodingException | NoSuchAlgorithmException | JSONException e3) {
                    int i11 = c.f9837c;
                    ch.c.b("c", "[" + str + "] TRANSACTION_END: Exception", e3);
                    return bundle2;
                }
            case 1:
                boolean z2 = bundle.getBoolean("is_success");
                new Bundle();
                dh.a.a(context).b(str, false);
                if (z2) {
                    e.w(obj);
                    ArrayList arrayList = cVar.f9839b;
                    throw null;
                }
                e.w(obj);
                ArrayList arrayList2 = cVar.f9839b;
                throw null;
            case 2:
                ArrayList<String> stringArrayList = bundle.getStringArrayList("path_list");
                if (stringArrayList != null) {
                    int i12 = c.f9837c;
                    StringBuilder sbT = e.t("[", str, "] DELETE_RESTORE_FILE: ");
                    sbT.append(stringArrayList.size());
                    ch.c.c("c", sbT.toString());
                    Iterator<String> it = stringArrayList.iterator();
                    while (it.hasNext()) {
                        new File(context.getFilesDir(), it.next()).delete();
                    }
                }
                return new Bundle();
            case 3:
                int i13 = c.f9837c;
                ch.c.c("c", "[" + str + "] CHECK_AND_UPDATE_REUSE_DB");
                Bundle bundle3 = new Bundle();
                bundle3.putBoolean("is_success", true);
                return bundle3;
            case 4:
                int i14 = c.f9837c;
                ch.c.c("c", "[" + str + "] COMPLETE_FILE");
                Bundle bundle4 = new Bundle();
                bundle4.putBoolean("is_success", true);
                return bundle4;
            case 5:
                int i15 = c.f9837c;
                ch.c.c("c", "[" + str + "] CLEAR_REUSE_FILE_DB");
                return new Bundle();
            case 6:
                int i16 = c.f9837c;
                ch.c.c("c", "[" + str + "] REQUEST_CANCEL");
                Bundle bundle5 = new Bundle();
                dh.a.a(context).b(str, true);
                return bundle5;
            case 7:
                int i17 = c.f9837c;
                ch.c.c("c", "[" + str + "] BACKUP_PREPARE");
                new Bundle();
                e.w(obj);
                dh.a.a(context).b(str, false);
                throw null;
            case 8:
                int i18 = c.f9837c;
                ch.c.c("c", "[" + str + "] GET_FILE_META");
                ParcelFileDescriptor parcelFileDescriptor = (ParcelFileDescriptor) bundle.getParcelable("meta_pfd");
                Bundle bundle6 = new Bundle();
                if (parcelFileDescriptor == null) {
                    ch.c.c("c", "[" + str + "] GET_FILE_META: meta_pfd is null");
                    return bundle6;
                }
                try {
                    JsonWriter jsonWriter = new JsonWriter(new FileWriter(parcelFileDescriptor.getFileDescriptor()));
                    a aVar2 = new a(str, jsonWriter);
                    try {
                        ch.c.a(LoggingConstants.VALUE_A, "[" + aVar2.f9834b + "] open");
                        try {
                            jsonWriter.beginArray();
                            break;
                        } catch (IOException e10) {
                            e10.printStackTrace();
                        }
                        e.w(obj);
                        throw null;
                    } catch (Throwable th3) {
                        th2 = th3;
                        aVar = aVar2;
                        if (aVar != null) {
                            ch.c.a(LoggingConstants.VALUE_A, "[" + aVar.f9834b + "] release");
                            JsonWriter jsonWriter2 = aVar.f9833a;
                            if (jsonWriter2 != null) {
                                try {
                                    jsonWriter2.endArray();
                                    jsonWriter2.flush();
                                    jsonWriter2.close();
                                } catch (IOException e11) {
                                    e11.printStackTrace();
                                }
                            }
                        }
                        try {
                            parcelFileDescriptor.close();
                            throw th2;
                        } catch (IOException e12) {
                            e12.printStackTrace();
                            throw th2;
                        }
                    }
                } catch (Throwable th4) {
                    th2 = th4;
                }
                break;
                break;
            case 9:
                boolean z3 = bundle.getBoolean("is_success");
                int i19 = c.f9837c;
                ch.c.c("c", "[" + str + "] BACKUP_COMPLETE: " + z3);
                dh.a.a(context).b(str, false);
                if (z3) {
                    e.w(obj);
                    throw null;
                }
                e.w(obj);
                throw null;
            case 10:
                int i20 = c.f9837c;
                ch.c.c("c", "[" + str + "] RESTORE_PREPARE");
                new Bundle();
                e.w(obj);
                throw null;
            case 11:
                int i21 = c.f9837c;
                ch.c.c("c", "[" + str + "] TRANSACTION_BEGIN");
                Bundle bundle7 = new Bundle();
                try {
                    String string3 = bundle.getString("record");
                    String string4 = bundle.getString("id");
                    if (string3 != null) {
                        new JSONObject(string3);
                    }
                    e.w(obj);
                    k9.c.u0(string4);
                    throw null;
                } catch (UnsupportedEncodingException | NoSuchAlgorithmException | JSONException e13) {
                    int i22 = c.f9837c;
                    ch.c.b("c", "[" + str + "] TRANSACTION_BEGIN: Exception", e13);
                    bundle7.putBoolean("is_success", false);
                    return bundle7;
                }
            case 12:
                int i23 = c.f9837c;
                ch.c.c("c", "[" + str + "] GET_FILE_LIST");
                new Bundle();
                e.w(obj);
                throw null;
            case 13:
                if (((ParcelFileDescriptor) bundle.getParcelable("pfd")) != null) {
                    e.w(obj);
                    throw null;
                }
                int i24 = c.f9837c;
                ch.c.c("c", "[" + str + "] GET_LARGE_FILE_LIST false");
                cVar.getClass();
                Bundle bundle8 = new Bundle();
                bundle8.putBoolean("is_success", false);
                return bundle8;
            case 14:
                e.w(obj);
                throw null;
            default:
                int i25 = c.f9837c;
                ch.c.c("c", "[" + str + "] RESTORE_FILE");
                Bundle bundle9 = new Bundle();
                if (bundle.getString("path") == null) {
                    return bundle9;
                }
                e.w(obj);
                throw null;
        }
    }
}
