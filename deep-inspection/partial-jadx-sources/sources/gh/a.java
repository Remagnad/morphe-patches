package gh;

import android.content.Context;
import android.os.Bundle;
import android.os.ParcelFileDescriptor;
import android.support.v4.media.e;
import com.honeyspace.common.log.LoggingConstants;
import com.samsung.context.sdk.samsunganalytics.internal.sender.buffering.database.TableInfo;
import gi.k;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.util.ArrayList;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements hh.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f12212a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ b f12213b;

    public /* synthetic */ a(b bVar, int i6) {
        this.f12212a = i6;
        this.f12213b = bVar;
    }

    /* JADX WARN: Code duplicated, block: B:95:0x0392 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @Override // hh.b
    public final Bundle a(Context context, Object obj, String str, Bundle bundle) throws Throwable {
        FileInputStream fileInputStream;
        int i6 = this.f12212a;
        b bVar = this.f12213b;
        FileInputStream fileInputStream2 = null;
        switch (i6) {
            case 0:
                Bundle bundle2 = new Bundle();
                b.e(bVar, 1, bundle.getString("path") + "_scloud_dwnload");
                ch.c.a(LoggingConstants.VALUE_B, "[" + str + "] RESTORE_FILE, " + bundle.getString("path"));
                if (k.x(bundle.getString("path"), bundle.getString("path") + "_scloud_origin")) {
                    b.e(bVar, 2, bundle.getString("path") + "_scloud_origin");
                    if (k.x(bundle.getString("path") + "_scloud_dwnload", bundle.getString("path"))) {
                        bundle2.putBoolean("is_success", true);
                    } else {
                        bundle2.putBoolean("is_success", false);
                    }
                } else {
                    bundle2.putBoolean("is_success", false);
                }
                return bundle2;
            case 1:
                boolean z2 = bundle.getBoolean("is_success");
                int i10 = b.f12214f;
                ch.c.c(LoggingConstants.VALUE_B, "[" + str + "] RESTORE_COMPLETE, " + z2);
                Bundle bundle3 = new Bundle();
                bundle3.putBoolean("is_success", true);
                if (z2) {
                    StringBuilder sbT = e.t("[", str, "] RESTORE_COMPLETE, restoredKeyList size : ");
                    sbT.append(bVar.f12216b.size());
                    ch.c.c(LoggingConstants.VALUE_B, sbT.toString());
                    ArrayList arrayList = bVar.f12216b;
                    if (arrayList.size() >= 0) {
                        e.w(obj);
                        throw null;
                    }
                    ArrayList<String> arrayList2 = bVar.f12217c;
                    if (arrayList2.size() > 0) {
                        for (String str2 : arrayList2) {
                            File file = new File(str2);
                            if (file.exists()) {
                                int i11 = b.f12214f;
                                StringBuilder sbM = i4.e.m("[", str, "] clearPreRestoredData() delete, name : ", str2, ", deleted : ");
                                sbM.append(file.delete());
                                ch.c.c(LoggingConstants.VALUE_B, sbM.toString());
                            }
                        }
                    }
                    ArrayList<String> arrayList3 = bVar.f12218d;
                    if (arrayList3.size() > 0) {
                        for (String str3 : arrayList3) {
                            File file2 = new File(str3);
                            if (file2.exists()) {
                                int i12 = b.f12214f;
                                StringBuilder sbM2 = i4.e.m("[", str, "] clearPreRestoredData() delete, name : ", str3, ", deleted : ");
                                sbM2.append(file2.delete());
                                ch.c.c(LoggingConstants.VALUE_B, sbM2.toString());
                            }
                        }
                        arrayList3.clear();
                    }
                } else {
                    b.d(bVar, obj);
                    bundle3.putBoolean("is_success", true);
                }
                return bundle3;
            case 2:
                new Bundle();
                e.w(obj);
                throw null;
            case 3:
                int i13 = b.f12214f;
                ch.c.c(LoggingConstants.VALUE_B, "[" + str + "] BACKUP_PREPARE");
                bVar.f12219e = "backup";
                bVar.f12216b.clear();
                bVar.f12217c.clear();
                bVar.f12218d.clear();
                new Bundle();
                e.w(obj);
                throw null;
            case 4:
                new Bundle();
                int i14 = bundle.getInt("start");
                int i15 = bundle.getInt("max_count");
                int i16 = b.f12214f;
                StringBuilder sbU = e.u("[", str, "] GET_ITEM_KEY, start: ", i14, ", max: ");
                sbU.append(i15);
                ch.c.c(LoggingConstants.VALUE_B, sbU.toString());
                e.w(obj);
                throw null;
            case 5:
                new Bundle();
                int i17 = bundle.getInt("start");
                int i18 = bundle.getInt("max_count");
                int i19 = b.f12214f;
                StringBuilder sbU2 = e.u("[", str, "] GET_FILE_META, start: ", i17, ", max: ");
                sbU2.append(i18);
                ch.c.c(LoggingConstants.VALUE_B, sbU2.toString());
                e.w(obj);
                throw null;
            case 6:
                Bundle bundle4 = new Bundle();
                ArrayList<String> stringArrayList = bundle.getStringArrayList("to_upload_list");
                if (((ParcelFileDescriptor) bundle.getParcelable("file_descriptor")) == null) {
                    int i20 = b.f12214f;
                    ch.c.c(LoggingConstants.VALUE_B, "[" + str + "] BACKUP_ITEM, pfd is null");
                    bundle4.putBoolean("is_success", false);
                    return bundle4;
                }
                bundle.getLong("max_size");
                if (stringArrayList != null) {
                    int i21 = b.f12214f;
                    StringBuilder sbT2 = e.t("[", str, "] BACKUP_ITEM, toUploadList: ");
                    sbT2.append(stringArrayList.size());
                    ch.c.c(LoggingConstants.VALUE_B, sbT2.toString());
                }
                e.w(obj);
                throw null;
            case 7:
                int i22 = b.f12214f;
                StringBuilder sbT3 = e.t("[", str, "] GET_FILE_PATH, ");
                sbT3.append(bVar.f12219e);
                ch.c.c(LoggingConstants.VALUE_B, sbT3.toString());
                String string = bundle.getString("path");
                boolean z3 = bundle.getBoolean("external");
                new Bundle();
                ch.c.a(LoggingConstants.VALUE_B, "[" + str + "] GET_FILE_PATH, " + string + ", " + z3);
                e.w(obj);
                throw null;
            case 8:
                boolean z9 = bundle.getBoolean("is_success");
                new Bundle();
                int i23 = b.f12214f;
                ch.c.c(LoggingConstants.VALUE_B, "[" + str + "] BACKUP_COMPLETE, " + z9);
                e.w(obj);
                throw null;
            case 9:
                int i24 = b.f12214f;
                ch.c.c(LoggingConstants.VALUE_B, "[" + str + "] RESTORE_PREPARE");
                bVar.f12219e = "restore";
                b.d(bVar, obj);
                new Bundle();
                e.w(obj);
                throw null;
            default:
                ParcelFileDescriptor parcelFileDescriptor = (ParcelFileDescriptor) bundle.getParcelable("file_descriptor");
                new Bundle();
                ArrayList arrayList4 = new ArrayList();
                new ArrayList();
                int i25 = b.f12214f;
                StringBuilder sbT4 = e.t("[", str, "] RESTORE_ITEM, count: ");
                sbT4.append(arrayList4.size());
                ch.c.c(LoggingConstants.VALUE_B, sbT4.toString());
                try {
                    try {
                        fileInputStream = new FileInputStream(parcelFileDescriptor.getFileDescriptor());
                        try {
                            byte[] bArr = new byte[(int) parcelFileDescriptor.getStatSize()];
                            fileInputStream.read(bArr);
                            JSONArray jSONArray = new JSONArray(new String(bArr));
                            for (int i26 = 0; i26 < jSONArray.length(); i26++) {
                                JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i26);
                                String strOptString = jSONObjectOptJSONObject.optString("key");
                                d dVar = new d(strOptString, jSONObjectOptJSONObject.optString("value"), jSONObjectOptJSONObject.optLong(TableInfo.COLUMN_NAME_TIMESTAMP));
                                ch.c.a(LoggingConstants.VALUE_B, "convertToBNRItems: " + strOptString + ", " + dVar.f12226a);
                                arrayList4.add(dVar);
                            }
                        } catch (IOException | JSONException e3) {
                            e = e3;
                            try {
                                e.printStackTrace();
                                if (fileInputStream != null) {
                                }
                                e.w(obj);
                                throw null;
                            } catch (Throwable th2) {
                                th = th2;
                                fileInputStream2 = fileInputStream;
                                fileInputStream = fileInputStream2;
                                if (fileInputStream != null) {
                                    try {
                                        fileInputStream.close();
                                    } catch (IOException e10) {
                                        e10.printStackTrace();
                                    }
                                    break;
                                }
                                throw th;
                            }
                        } catch (Throwable th3) {
                            th = th3;
                            if (fileInputStream != null) {
                                fileInputStream.close();
                                break;
                            }
                            throw th;
                        }
                    } catch (IOException | JSONException e11) {
                        e = e11;
                        fileInputStream = null;
                    } catch (Throwable th4) {
                        th = th4;
                        fileInputStream = fileInputStream2;
                        if (fileInputStream != null) {
                            fileInputStream.close();
                            break;
                        }
                        throw th;
                    }
                    fileInputStream.close();
                    break;
                } catch (IOException e12) {
                    e12.printStackTrace();
                }
                e.w(obj);
                throw null;
        }
    }
}
