package jh;

import android.content.Context;
import android.os.Bundle;
import android.os.ParcelFileDescriptor;
import android.support.v4.media.e;
import android.text.TextUtils;
import ch.c;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.samsung.context.sdk.samsunganalytics.internal.sender.buffering.database.TableInfo;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements hh.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f15640a;

    /* JADX WARN: Code duplicated, block: B:119:0x017a A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:74:0x013f  */
    /* JADX WARN: Code duplicated, block: B:91:0x015d  */
    /* JADX WARN: Code restructure failed: missing block: B:79:0x0147, code lost:
    
        if (r7 != 0) goto L80;
     */
    /* JADX WARN: Code restructure failed: missing block: B:86:0x0154, code lost:
    
        if (r7 != 0) goto L80;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r12v1 */
    /* JADX WARN: Type inference failed for: r12v2 */
    /* JADX WARN: Type inference failed for: r12v3 */
    /* JADX WARN: Type inference failed for: r1v10 */
    /* JADX WARN: Type inference failed for: r1v11 */
    /* JADX WARN: Type inference failed for: r1v12 */
    /* JADX WARN: Type inference failed for: r1v13 */
    /* JADX WARN: Type inference failed for: r1v14, types: [java.io.File] */
    /* JADX WARN: Type inference failed for: r1v15 */
    /* JADX WARN: Type inference failed for: r1v16 */
    /* JADX WARN: Type inference failed for: r1v17, types: [java.io.File] */
    /* JADX WARN: Type inference failed for: r1v18 */
    /* JADX WARN: Type inference failed for: r1v19 */
    /* JADX WARN: Type inference failed for: r1v2, types: [java.lang.String[]] */
    /* JADX WARN: Type inference failed for: r1v20 */
    /* JADX WARN: Type inference failed for: r1v21 */
    /* JADX WARN: Type inference failed for: r1v22 */
    /* JADX WARN: Type inference failed for: r1v23 */
    /* JADX WARN: Type inference failed for: r1v24 */
    /* JADX WARN: Type inference failed for: r1v25 */
    /* JADX WARN: Type inference failed for: r1v3 */
    /* JADX WARN: Type inference failed for: r1v4 */
    /* JADX WARN: Type inference failed for: r1v5 */
    /* JADX WARN: Type inference failed for: r1v6 */
    /* JADX WARN: Type inference failed for: r1v7 */
    /* JADX WARN: Type inference failed for: r1v8 */
    /* JADX WARN: Type inference failed for: r1v9 */
    /* JADX WARN: Type inference failed for: r7v1 */
    /* JADX WARN: Type inference failed for: r7v10 */
    /* JADX WARN: Type inference failed for: r7v11 */
    /* JADX WARN: Type inference failed for: r7v12, types: [java.io.BufferedReader] */
    /* JADX WARN: Type inference failed for: r7v13 */
    /* JADX WARN: Type inference failed for: r7v14 */
    /* JADX WARN: Type inference failed for: r7v15 */
    /* JADX WARN: Type inference failed for: r7v17 */
    /* JADX WARN: Type inference failed for: r7v18 */
    /* JADX WARN: Type inference failed for: r7v19 */
    /* JADX WARN: Type inference failed for: r7v2 */
    /* JADX WARN: Type inference failed for: r7v20, types: [java.io.BufferedReader] */
    /* JADX WARN: Type inference failed for: r7v21 */
    /* JADX WARN: Type inference failed for: r7v22, types: [int] */
    /* JADX WARN: Type inference failed for: r7v24 */
    /* JADX WARN: Type inference failed for: r7v25 */
    /* JADX WARN: Type inference failed for: r7v26 */
    /* JADX WARN: Type inference failed for: r7v27 */
    /* JADX WARN: Type inference failed for: r7v28 */
    /* JADX WARN: Type inference failed for: r7v29 */
    /* JADX WARN: Type inference failed for: r7v3, types: [java.io.BufferedReader] */
    /* JADX WARN: Type inference failed for: r7v4 */
    /* JADX WARN: Type inference failed for: r7v5 */
    /* JADX WARN: Type inference failed for: r7v6 */
    /* JADX WARN: Type inference failed for: r7v7 */
    /* JADX WARN: Type inference failed for: r7v8 */
    /* JADX WARN: Type inference failed for: r7v9 */
    /* JADX WARN: Type inference failed for: r8v8, types: [java.lang.Object] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static Bundle b(Context context, Object obj, String str, Bundle bundle) throws Throwable {
        ?? bufferedReader;
        JSONException e3;
        IOException e10;
        FileNotFoundException e11;
        ?? r10;
        ?? r11;
        c.c("RecordSyncManager", "FILE_WRITE_DONE : " + str);
        long[] longArray = bundle.getLongArray("local_id");
        ?? stringArray = bundle.getStringArray("server_id");
        String[] stringArray2 = bundle.getStringArray("table_name");
        String string = bundle.getString("download_file_path");
        Bundle bundle2 = new Bundle();
        HashMap map = new HashMap();
        boolean z2 = false;
        if (string == null) {
            bundle2.putBoolean("is_success", false);
            return bundle2;
        }
        if (stringArray != 0) {
            bufferedReader = 0;
            while (bufferedReader < stringArray.length) {
                map.put(stringArray[bufferedReader], Integer.valueOf((int) bufferedReader));
                bufferedReader++;
            }
        }
        e.w(obj);
        ?? r12 = 0;
        try {
            try {
                try {
                    try {
                        stringArray = new File(context.getFilesDir(), string);
                        try {
                            bufferedReader = new BufferedReader(new FileReader((File) stringArray));
                            try {
                                try {
                                    StringBuilder sb2 = new StringBuilder();
                                    while (true) {
                                        String line = bufferedReader.readLine();
                                        if (line == null) {
                                            bufferedReader.close();
                                            z2 = true;
                                            stringArray = stringArray;
                                            bufferedReader = bufferedReader;
                                            break;
                                        }
                                        if (line.equals("--")) {
                                            JSONObject jSONObject = new JSONObject(sb2.toString());
                                            sb2.setLength(0);
                                            JSONArray jSONArray = jSONObject.getJSONArray("records");
                                            if (jSONArray.length() > 0) {
                                                JSONObject jSONObject2 = jSONArray.getJSONObject(0);
                                                c.a("RecordSyncManager", "object : " + jSONObject2.toString());
                                                String strOptString = jSONObject2.optString("record_id");
                                                if (TextUtils.isEmpty(strOptString)) {
                                                    bundle2.putBoolean("is_success", false);
                                                    try {
                                                        bufferedReader.close();
                                                    } catch (IOException e12) {
                                                        e12.printStackTrace();
                                                    }
                                                    return bundle2;
                                                }
                                                int iIntValue = ((Integer) map.get(strOptString)).intValue();
                                                long j10 = longArray[iIntValue];
                                                String str2 = stringArray2[iIntValue];
                                                if (!map.containsKey(strOptString) || j10 > 0) {
                                                    throw null;
                                                }
                                                throw null;
                                            }
                                        } else if (line.contains("cid:") || line.contains("tableName:") || line.contains("tableVersion:")) {
                                            c.c("RecordSyncManager", line);
                                        } else if (line.equals("--1QAZXSW2") || line.equals("\r\n")) {
                                            c.c("RecordSyncManager", "Start Boundary : 1QAZXSW2");
                                        } else {
                                            sb2.append(line);
                                        }
                                    }
                                } catch (Throwable th2) {
                                    th = th2;
                                    if (bufferedReader != 0) {
                                        try {
                                            bufferedReader.close();
                                        } catch (IOException e13) {
                                            e13.printStackTrace();
                                        }
                                    }
                                    throw th;
                                }
                            } catch (FileNotFoundException e14) {
                                e11 = e14;
                                e11.printStackTrace();
                                r11 = stringArray;
                                r10 = bufferedReader;
                            } catch (IOException e15) {
                                e10 = e15;
                                e10.printStackTrace();
                                r11 = stringArray;
                                r10 = bufferedReader;
                            } catch (JSONException e16) {
                                e3 = e16;
                                e3.printStackTrace();
                                if (bufferedReader != 0) {
                                    r11 = stringArray;
                                    r10 = bufferedReader;
                                    r10.close();
                                    stringArray = r11;
                                    bufferedReader = r10;
                                }
                                if (stringArray != 0) {
                                    stringArray.delete();
                                }
                                new File(context.getFilesDir(), string).createNewFile();
                                bundle2.putBoolean("is_success", z2);
                                return bundle2;
                            }
                        } catch (FileNotFoundException e17) {
                            e = e17;
                            bufferedReader = 0;
                            stringArray = stringArray;
                            e11 = e;
                            e11.printStackTrace();
                            r11 = stringArray;
                            r10 = bufferedReader;
                        } catch (IOException e18) {
                            e = e18;
                            bufferedReader = 0;
                            stringArray = stringArray;
                            e10 = e;
                            e10.printStackTrace();
                            r11 = stringArray;
                            r10 = bufferedReader;
                        } catch (JSONException e19) {
                            e = e19;
                            bufferedReader = 0;
                            stringArray = stringArray;
                            e3 = e;
                            e3.printStackTrace();
                            if (bufferedReader != 0) {
                                r11 = stringArray;
                                r10 = bufferedReader;
                                r10.close();
                                stringArray = r11;
                                bufferedReader = r10;
                            }
                            if (stringArray != 0) {
                                stringArray.delete();
                            }
                            new File(context.getFilesDir(), string).createNewFile();
                            bundle2.putBoolean("is_success", z2);
                            return bundle2;
                        }
                    } catch (IOException e20) {
                        e20.printStackTrace();
                    }
                } catch (Throwable th3) {
                    th = th3;
                    bufferedReader = r12;
                    if (bufferedReader != 0) {
                        bufferedReader.close();
                    }
                    throw th;
                }
            } catch (FileNotFoundException e21) {
                e = e21;
                stringArray = 0;
                bufferedReader = 0;
            } catch (IOException e22) {
                e = e22;
                stringArray = 0;
                bufferedReader = 0;
            } catch (JSONException e23) {
                e = e23;
                stringArray = 0;
                bufferedReader = 0;
            }
            if (stringArray != 0) {
                stringArray.delete();
            }
            try {
                new File(context.getFilesDir(), string).createNewFile();
            } catch (IOException e24) {
                e24.printStackTrace();
            }
            bundle2.putBoolean("is_success", z2);
            return bundle2;
        } catch (Throwable th4) {
            th = th4;
            r12 = bufferedReader;
        }
    }

    @Override // hh.b
    public final Bundle a(Context context, Object obj, String str, Bundle bundle) {
        String str2;
        String str3;
        Bundle bundle2;
        String str4;
        boolean z2;
        switch (this.f15640a) {
            case 0:
                c.c("FileSyncManager", "IS_COLD_STARTABLE : " + str);
                e.w(obj);
                throw null;
            case 1:
                c.c("FileSyncManager", "PREPARE To Sync : " + str);
                bundle.getStringArray("sync_key");
                bundle.getLongArray(TableInfo.COLUMN_NAME_TIMESTAMP);
                bundle.getStringArray("tag");
                bundle.getString("account_name");
                bundle.getString("account_type");
                bundle.getBoolean("is_cold_start", false);
                e.w(obj);
                throw null;
            case 2:
                c.c("FileSyncManager", "GET_ATTACHMENT_INFO : " + str + ", v : " + bundle.getInt("data_version"));
                bundle.getString("local_id");
                e.w(obj);
                throw null;
            case 3:
                c.c("FileSyncManager", "UPLOAD : " + str + ", v : " + bundle.getInt("data_version"));
                bundle.getString("local_id");
                bundle.getStringArray("upload_file_list");
                new HashMap();
                e.w(obj);
                throw null;
            case 4:
                c.c("FileSyncManager", "DOWNLOAD : " + str + ", v : " + bundle.getInt("data_version"));
                String string = bundle.getString("local_id");
                bundle.getString("sync_key");
                if (bundle.containsKey("download_file_list")) {
                }
                bundle.getStringArray("deleted_file_list");
                ParcelFileDescriptor parcelFileDescriptor = (ParcelFileDescriptor) bundle.getParcelable("content_sync_file");
                Long lValueOf = Long.valueOf(bundle.getLong(TableInfo.COLUMN_NAME_TIMESTAMP, 0L));
                try {
                    BufferedReader bufferedReader = new BufferedReader(new FileReader(parcelFileDescriptor.getFileDescriptor()));
                    do {
                        try {
                            try {
                            } catch (IOException e3) {
                                e3.printStackTrace();
                            }
                            break;
                        } catch (Throwable th2) {
                            try {
                                bufferedReader.close();
                                throw th2;
                            } catch (IOException e10) {
                                e10.printStackTrace();
                                throw th2;
                            }
                        }
                    } while (bufferedReader.readLine() != null);
                    try {
                        bufferedReader.close();
                    } catch (IOException e11) {
                        e11.printStackTrace();
                    }
                    c.c("FileSyncManager", "read content file complete : content.sync");
                } catch (Exception e12) {
                    c.b("FileSyncManager", "read content file err. FILE : content.sync", e12);
                }
                Bundle bundle3 = new Bundle();
                try {
                    if (string == null) {
                        e.w(obj);
                        lValueOf.longValue();
                        throw null;
                    }
                    e.w(obj);
                    lValueOf.longValue();
                    throw null;
                } catch (UnsupportedOperationException e13) {
                    if (!"FAIL_CORRUPTED_FILE".equals(e13.getMessage())) {
                        throw e13;
                    }
                    bundle3.putBoolean("need_recover", true);
                    return bundle3;
                }
            case 5:
                c.c("FileSyncManager", "DELETE : " + str);
                bundle.getString("local_id");
                e.w(obj);
                throw null;
            case 6:
                c.c("FileSyncManager", "COMPLETE : " + str);
                bundle.getString("local_id");
                bundle.getString("sync_key");
                bundle.getLong(TableInfo.COLUMN_NAME_TIMESTAMP);
                bundle.getInt("rcode");
                e.w(obj);
                throw null;
            case 7:
                c.c("RecordSyncManager", "IsSyncable : " + str);
                Bundle bundle4 = new Bundle();
                bundle4.putBoolean("is_syncable", true);
                return bundle4;
            case 8:
                c.c("RecordSyncManager", "IS_COLD_STARTABLE : " + str);
                e.w(obj);
                throw null;
            case 9:
                c.c("RecordSyncManager", "LAST_SYNC_TIME : " + str + ", extras : " + bundle);
                e.w(obj);
                if (bundle == null || !bundle.containsKey("last_sync_time")) {
                    throw null;
                }
                bundle.getLong("last_sync_time");
                throw null;
            case 10:
                c.c("RecordSyncManager", "READY : " + str);
                bundle.getStringArray("server_id");
                bundle.getString("account_name");
                bundle.getString("account_type");
                bundle.getBoolean("is_cold_start");
                new Bundle();
                e.w(obj);
                throw null;
            case 11:
                String str5 = "--";
                c.c("RecordSyncManager", "GET_LOCAL_FILES : " + str);
                long[] longArray = bundle.getLongArray("local_id");
                String[] stringArray = bundle.getStringArray("server_id");
                boolean[] booleanArray = bundle.getBooleanArray("deleted");
                String[] stringArray2 = bundle.getStringArray("table_name");
                String[] stringArray3 = bundle.getStringArray("cid_table_index");
                Bundle bundle5 = new Bundle();
                String str6 = "is_success";
                if (stringArray3 != null) {
                    HashMap map = new HashMap();
                    String[] strArr = new String[stringArray3.length];
                    String[] strArr2 = new String[stringArray3.length];
                    String[] strArr3 = new String[stringArray3.length];
                    HashMap map2 = new HashMap();
                    CharSequence charSequence = "\r\n";
                    ArrayList arrayList = new ArrayList();
                    e.w(obj);
                    if (longArray != null) {
                        for (int i6 = 0; i6 < longArray.length; i6++) {
                            long j10 = longArray[i6];
                            boolean z3 = booleanArray[i6];
                            String str7 = stringArray2[i6];
                            if (z3) {
                                throw null;
                            }
                            arrayList.add(new kh.a(j10, stringArray[i6], z3, str7));
                        }
                    }
                    for (int i10 = 0; i10 < stringArray3.length; i10++) {
                        String[] strArrSplit = stringArray3[i10].split(PairAppsItem.DELIMITER_USER_ID);
                        if (strArrSplit.length < 3) {
                            c.b("RecordSyncManager", "index format is wrong : " + stringArray3[i10], null);
                            bundle5.putBoolean("is_success", false);
                        } else {
                            strArr[i10] = strArrSplit[0];
                            strArr2[i10] = strArrSplit[1];
                            strArr3[i10] = strArrSplit[2];
                            map.put(strArr2[i10], Integer.valueOf(i10));
                            ArrayList arrayList2 = new ArrayList();
                            for (int i11 = 0; i11 < arrayList.size(); i11++) {
                                if (strArr2[i10].equals(((kh.a) arrayList.get(i11)).f16538a)) {
                                    arrayList2.add(arrayList.get(i11));
                                }
                            }
                            map2.put(strArr2[i10], arrayList2);
                        }
                    }
                    String strQ = e.q("sync_toUploadFile_", str);
                    String strQ2 = e.q("sync_toDownloadFile_", str);
                    File file = new File(context.getFilesDir(), strQ);
                    File file2 = new File(context.getFilesDir(), strQ2);
                    try {
                        if (file.exists()) {
                            file.delete();
                        }
                        if (file2.exists()) {
                            file2.delete();
                        }
                        file.createNewFile();
                        file2.createNewFile();
                        break;
                    } catch (IOException e14) {
                        e14.printStackTrace();
                    }
                    if (map2.size() > 0) {
                        try {
                            ArrayList arrayList3 = new ArrayList();
                            FileWriter fileWriter = new FileWriter(file);
                            Iterator it = map2.keySet().iterator();
                            while (it.hasNext()) {
                                String str8 = (String) it.next();
                                c.c("RecordSyncManager", "table : " + str8);
                                int size = ((List) map2.get(str8)).size();
                                c.a("RecordSyncManager", "total upload size... " + size);
                                int i12 = 0;
                                while (size > 0) {
                                    JSONArray jSONArray = new JSONArray();
                                    Iterator it2 = it;
                                    JSONObject jSONObject = new JSONObject();
                                    str4 = str6;
                                    int i13 = size <= 500 ? size : 500;
                                    str2 = strQ2;
                                    try {
                                        StringBuilder sb2 = new StringBuilder();
                                        str3 = strQ;
                                        try {
                                            sb2.append("now upload size... ");
                                            sb2.append(i13);
                                            c.a("RecordSyncManager", sb2.toString());
                                            int i14 = i12 * 500;
                                            bundle2 = bundle5;
                                            for (int i15 = i14; i15 < i14 + i13; i15++) {
                                                try {
                                                    arrayList3.add(((List) map2.get(str8)).get(i15));
                                                } catch (IOException e15) {
                                                    e = e15;
                                                    e.printStackTrace();
                                                    z2 = false;
                                                    Bundle bundle6 = bundle2;
                                                    bundle6.putString("upload_file_path", str3);
                                                    bundle6.putString("download_file_path", str2);
                                                    bundle6.putBoolean(str4, z2);
                                                    return bundle6;
                                                } catch (JSONException e16) {
                                                    e = e16;
                                                    e.printStackTrace();
                                                    z2 = false;
                                                    Bundle bundle7 = bundle2;
                                                    bundle7.putString("upload_file_path", str3);
                                                    bundle7.putString("download_file_path", str2);
                                                    bundle7.putBoolean(str4, z2);
                                                    return bundle7;
                                                }
                                            }
                                            Iterator it3 = arrayList3.iterator();
                                            if (it3.hasNext()) {
                                                String str9 = ((kh.a) it3.next()).f16538a;
                                                throw null;
                                            }
                                            jSONObject.put("records", jSONArray);
                                            c.a("RecordSyncManager", "payload : " + jSONObject.toString());
                                            String str10 = str5;
                                            CharSequence charSequence2 = charSequence;
                                            fileWriter.append((CharSequence) str10).append((CharSequence) "1QAZXSW2").append(charSequence2);
                                            fileWriter.append((CharSequence) "cid:").append((CharSequence) strArr[((Integer) map.get(str8)).intValue()]).append(charSequence2);
                                            fileWriter.append((CharSequence) "tableName:").append((CharSequence) str8).append(charSequence2);
                                            fileWriter.append((CharSequence) "tableVersion:").append((CharSequence) strArr3[((Integer) map.get(str8)).intValue()]).append(charSequence2);
                                            fileWriter.write(jSONObject.toString());
                                            fileWriter.append(charSequence2);
                                            fileWriter.append((CharSequence) str10).append(charSequence2);
                                            i12++;
                                            size -= i13;
                                            arrayList3.clear();
                                            it = it2;
                                            str6 = str4;
                                            str5 = str10;
                                            charSequence = charSequence2;
                                            strQ = str3;
                                            bundle5 = bundle2;
                                            strQ2 = str2;
                                        } catch (IOException e17) {
                                            e = e17;
                                            bundle2 = bundle5;
                                            e.printStackTrace();
                                            z2 = false;
                                            Bundle bundle8 = bundle2;
                                            bundle8.putString("upload_file_path", str3);
                                            bundle8.putString("download_file_path", str2);
                                            bundle8.putBoolean(str4, z2);
                                            return bundle8;
                                        } catch (JSONException e18) {
                                            e = e18;
                                            bundle2 = bundle5;
                                            e.printStackTrace();
                                            z2 = false;
                                            Bundle bundle9 = bundle2;
                                            bundle9.putString("upload_file_path", str3);
                                            bundle9.putString("download_file_path", str2);
                                            bundle9.putBoolean(str4, z2);
                                            return bundle9;
                                        }
                                    } catch (IOException e19) {
                                        e = e19;
                                        str3 = strQ;
                                    } catch (JSONException e20) {
                                        e = e20;
                                        str3 = strQ;
                                    }
                                }
                            }
                            str2 = strQ2;
                            str3 = strQ;
                            bundle2 = bundle5;
                            str4 = str6;
                            fileWriter.flush();
                            fileWriter.close();
                        } catch (IOException e21) {
                            e = e21;
                            str2 = strQ2;
                            str3 = strQ;
                            bundle2 = bundle5;
                            str4 = str6;
                        } catch (JSONException e22) {
                            e = e22;
                            str2 = strQ2;
                            str3 = strQ;
                            bundle2 = bundle5;
                            str4 = str6;
                        }
                    } else {
                        str2 = strQ2;
                        str3 = strQ;
                        bundle2 = bundle5;
                        str4 = "is_success";
                    }
                    z2 = true;
                    Bundle bundle10 = bundle2;
                    bundle10.putString("upload_file_path", str3);
                    bundle10.putString("download_file_path", str2);
                    bundle10.putBoolean(str4, z2);
                    return bundle10;
                }
                c.b("RecordSyncManager", "index is null...", null);
                bundle5.putBoolean("is_success", false);
                return bundle5;
            case 12:
                return b(context, obj, str, bundle);
            case 13:
                c.c("RecordSyncManager", "COMPLETE : " + str);
                long[] longArray2 = bundle.getLongArray("local_id");
                String[] stringArray4 = bundle.getStringArray("table_name");
                int i16 = bundle.getInt("rcode");
                if (i16 != 301) {
                    c.a("RecordSyncManager", "upload not success, rCode : " + i16);
                }
                e.w(obj);
                if (longArray2 == null || longArray2.length <= 0) {
                    return null;
                }
                String str11 = stringArray4[0];
                long j11 = longArray2[0];
                throw null;
            default:
                c.c("RecordSyncManager", "GET_LOCAL_INFO : " + str);
                new Bundle();
                e.w(obj);
                throw null;
        }
    }
}
