package fh;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.ParcelFileDescriptor;
import android.support.v4.media.e;
import android.util.JsonReader;
import android.util.JsonWriter;
import android.util.Log;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LoggingConstants;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements hh.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f11227a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ b f11228b;

    public /* synthetic */ a(b bVar, int i6) {
        this.f11227a = i6;
        this.f11228b = bVar;
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0317 A[Catch: FileNotFoundException -> 0x0331, TryCatch #15 {FileNotFoundException -> 0x0331, blocks: (B:98:0x030f, B:100:0x0317, B:101:0x031c), top: B:270:0x030f }] */
    /* JADX WARN: Code duplicated, block: B:109:0x0345  */
    /* JADX WARN: Code duplicated, block: B:116:0x0371  */
    /* JADX WARN: Code duplicated, block: B:119:0x037c A[Catch: FileNotFoundException -> 0x0396, TryCatch #10 {FileNotFoundException -> 0x0396, blocks: (B:117:0x0374, B:119:0x037c, B:120:0x0381), top: B:262:0x0374 }] */
    /* JADX WARN: Code duplicated, block: B:221:0x06e8  */
    /* JADX WARN: Code duplicated, block: B:90:0x02e0  */
    /* JADX WARN: Code duplicated, block: B:97:0x030c  */
    @Override // hh.b
    public final Bundle a(Context context, Object obj, String str, Bundle bundle) throws Throwable {
        Cursor cursor;
        Cursor cursor2;
        eh.a aVar;
        eh.a aVar2;
        String str2;
        eh.a aVar3;
        eh.a aVar4;
        Throwable th2;
        Iterator it;
        List arrayList;
        String stackTraceString;
        Iterator it2;
        List arrayList2;
        String stackTraceString2;
        int i6 = this.f11227a;
        String str3 = "checksum";
        String str4 = "path";
        b bVar = this.f11228b;
        switch (i6) {
            case 0:
                int i10 = b.f11229e;
                ch.c.c(LoggingConstants.VALUE_B, "[" + str + "] RESTORE_FILE");
                Bundle bundle2 = new Bundle();
                bundle2.putBoolean("is_success", true);
                String string = bundle.getString("path", null);
                String string2 = bundle.getString("startKey", "0");
                String string3 = bundle.getString("nextKey", "0");
                boolean z2 = bundle.getBoolean("complete", false);
                if (string == null) {
                    string = com.honeyspace.ui.common.parser.a.k(str, "_restoreitem_", string2);
                }
                try {
                    ParcelFileDescriptor parcelFileDescriptorOpen = ParcelFileDescriptor.open(new File(b.e(bVar, context), string), 939524096);
                    bundle2.putString("path", string);
                    bundle2.putParcelable("file_descriptor", parcelFileDescriptorOpen);
                    dh.b.Y(context).N(str, new gh.c(string, string2, string3, z2));
                    HashMap map = bVar.f11232c;
                    List arrayList3 = (List) map.get(str);
                    if (arrayList3 == null) {
                        arrayList3 = new ArrayList();
                    }
                    arrayList3.add(parcelFileDescriptorOpen);
                    map.put(str, arrayList3);
                } catch (FileNotFoundException unused) {
                    bundle2.putBoolean("is_success", false);
                }
                return bundle2;
            case 1:
                int i11 = b.f11229e;
                ch.c.c(LoggingConstants.VALUE_B, "[" + str + "] CHECK_AND_UPDATE_REUSE_DB");
                Bundle bundle3 = new Bundle();
                bundle3.putBoolean("is_success", true);
                ArrayList arrayList4 = new ArrayList();
                dh.b bVarY = dh.b.Y(context);
                Cursor cursorQuery = bVarY.getReadableDatabase().query("reuse_files", null, "sourcekey = ?", new String[]{str}, null, null, null);
                while (cursorQuery != null) {
                    try {
                        if (!cursorQuery.moveToNext()) {
                            Bundle bundle4 = bundle3;
                            cursor = cursorQuery;
                            if (cursor != null) {
                                cursor.close();
                            }
                            if (arrayList4.size() > 0 && arrayList4.size() != 0) {
                                ch.c.c("ReuseDBHelper", "removeReuseFile() is called~!, " + arrayList4.size());
                                bVarY.getReadableDatabase().delete("reuse_files", "path IN (?)", (String[]) arrayList4.toArray(new String[arrayList4.size()]));
                            }
                            return bundle4;
                        }
                        String str5 = str4;
                        String string4 = cursorQuery.getString(cursorQuery.getColumnIndex(str4));
                        String string5 = cursorQuery.getString(cursorQuery.getColumnIndex(str3));
                        String str6 = str3;
                        Bundle bundle5 = bundle3;
                        boolean z3 = cursorQuery.getInt(cursorQuery.getColumnIndex("complete")) == 1;
                        try {
                            cursor2 = cursorQuery;
                            try {
                                try {
                                    File file = new File(context.getFilesDir(), string4);
                                    if (!file.isFile() || file.length() == 0) {
                                        arrayList4.add(string4);
                                        ContentValues contentValues = new ContentValues();
                                        contentValues.put("offset", Long.valueOf(file.length()));
                                        contentValues.put("complete", (Integer) 0);
                                        bVarY.getWritableDatabase().update("reuse_files", contentValues, "path = '" + string4 + "'", null);
                                    } else if (!z3) {
                                        ContentValues contentValues2 = new ContentValues();
                                        contentValues2.put("offset", Long.valueOf(file.length()));
                                        contentValues2.put("complete", (Integer) 0);
                                        bVarY.getWritableDatabase().update("reuse_files", contentValues2, "path = '" + string4 + "'", null);
                                    } else if (!k9.a.N(new FileInputStream(file)).equals(string5)) {
                                        file.delete();
                                        ContentValues contentValues3 = new ContentValues();
                                        contentValues3.put("offset", (Integer) 0);
                                        contentValues3.put("complete", (Integer) 0);
                                        bVarY.getWritableDatabase().update("reuse_files", contentValues3, "path = '" + string4 + "'", null);
                                    }
                                } catch (FileNotFoundException e3) {
                                    e = e3;
                                    int i12 = b.f11229e;
                                    ch.c.b(LoggingConstants.VALUE_B, "[" + str + "] FileNotFoundException", e);
                                    new File(context.getFilesDir(), string4).delete();
                                    ContentValues contentValues4 = new ContentValues();
                                    contentValues4.put("offset", (Integer) 0);
                                    contentValues4.put("complete", (Integer) 0);
                                    bVarY.getWritableDatabase().update("reuse_files", contentValues4, "path = '" + string4 + "'", null);
                                }
                            } catch (Throwable th3) {
                                th = th3;
                            }
                        } catch (FileNotFoundException e10) {
                            e = e10;
                            cursor2 = cursorQuery;
                        }
                        bundle3 = bundle5;
                        cursorQuery = cursor2;
                        str4 = str5;
                        str3 = str6;
                    } catch (Throwable th4) {
                        th = th4;
                        cursor2 = cursorQuery;
                    }
                    cursor2.close();
                    throw th;
                }
                Bundle bundle6 = bundle3;
                cursor = cursorQuery;
                if (cursor != null) {
                    cursor.close();
                }
                if (arrayList4.size() > 0) {
                    ch.c.c("ReuseDBHelper", "removeReuseFile() is called~!, " + arrayList4.size());
                    bVarY.getReadableDatabase().delete("reuse_files", "path IN (?)", (String[]) arrayList4.toArray(new String[arrayList4.size()]));
                }
                return bundle6;
            case 2:
                int i13 = b.f11229e;
                ch.c.c(LoggingConstants.VALUE_B, "[" + str + "] CLEAR_REUSE_FILE_DB");
                Bundle bundle7 = new Bundle();
                Iterator it3 = dh.b.Y(context).Z(str).iterator();
                while (it3.hasNext()) {
                    new File(b.e(bVar, context), (String) it3.next()).delete();
                }
                dh.b.Y(context).U(str);
                bundle7.putBoolean("is_success", true);
                return bundle7;
            case 3:
                int i14 = b.f11229e;
                ch.c.c(LoggingConstants.VALUE_B, "[" + str + "] REQUEST_CANCEL");
                Bundle bundle8 = new Bundle();
                dh.a.a(context).b(str, true);
                return bundle8;
            case 4:
                int i15 = b.f11229e;
                ch.c.c(LoggingConstants.VALUE_B, "[" + str + "] GET_KEY_AND_DATE");
                ParcelFileDescriptor parcelFileDescriptor = (ParcelFileDescriptor) bundle.getParcelable("file_descriptor");
                Bundle bundle9 = new Bundle();
                if (parcelFileDescriptor == null) {
                    ch.c.c(LoggingConstants.VALUE_B, "[" + str + "] pfd is null");
                    return bundle9;
                }
                List arrayList5 = (List) bVar.f11232c.get(str);
                if (arrayList5 == null) {
                    arrayList5 = new ArrayList();
                }
                arrayList5.add(parcelFileDescriptor);
                bVar.f11232c.put(str, arrayList5);
                try {
                    aVar = new eh.a(str, new JsonWriter(new FileWriter(parcelFileDescriptor.getFileDescriptor())), 0);
                    try {
                        aVar.a();
                        e.w(obj);
                        throw null;
                    } catch (Throwable th5) {
                        th = th5;
                        Throwable th6 = th;
                        if (aVar != null) {
                            aVar.b();
                        }
                        try {
                            parcelFileDescriptor.close();
                            throw th6;
                        } catch (IOException e11) {
                            e11.printStackTrace();
                            throw th6;
                        }
                    }
                } catch (Throwable th7) {
                    th = th7;
                    aVar = null;
                }
                break;
            case 5:
                int i16 = b.f11229e;
                ch.c.c(LoggingConstants.VALUE_B, "[" + str + "] GET_RECORD");
                Bundle bundle10 = new Bundle();
                bundle10.putBoolean("is_success", false);
                ParcelFileDescriptor parcelFileDescriptor2 = (ParcelFileDescriptor) bundle.getParcelable("record_pfd");
                ParcelFileDescriptor parcelFileDescriptor3 = (ParcelFileDescriptor) bundle.getParcelable("idlist_file");
                if (parcelFileDescriptor2 == null || parcelFileDescriptor3 == null) {
                    ch.c.c(LoggingConstants.VALUE_B, "[" + str + "] pfd is null or uploadList is null");
                    return bundle10;
                }
                List arrayList6 = (List) bVar.f11232c.get(str);
                if (arrayList6 == null) {
                    arrayList6 = new ArrayList();
                }
                arrayList6.add(parcelFileDescriptor2);
                arrayList6.add(parcelFileDescriptor3);
                bVar.f11232c.put(str, arrayList6);
                ArrayList arrayListD = b.d(bVar, new JsonReader(new FileReader(parcelFileDescriptor3.getFileDescriptor())));
                Uri.parse(bundle.getString("observing_uri"));
                try {
                    JsonWriter jsonWriter = new JsonWriter(new FileWriter(parcelFileDescriptor2.getFileDescriptor()));
                    arrayListD.size();
                    aVar2 = new eh.a(str, jsonWriter);
                    try {
                        aVar2.a();
                        e.w(obj);
                        throw null;
                    } catch (Throwable th8) {
                        th = th8;
                        Throwable th9 = th;
                        if (aVar2 != null) {
                            aVar2.b();
                        }
                        try {
                            parcelFileDescriptor2.close();
                            throw th9;
                        } catch (IOException e12) {
                            e12.printStackTrace();
                            throw th9;
                        }
                    }
                } catch (Throwable th10) {
                    th = th10;
                    aVar2 = null;
                }
                break;
            case 6:
                String str7 = ParserConstants.VALUE_TRUE;
                int i17 = b.f11229e;
                ch.c.c(LoggingConstants.VALUE_B, "[" + str + "] PUT_RECORD");
                Bundle bundle11 = new Bundle();
                bundle11.putBoolean("is_success", false);
                ArrayList<String> stringArrayList = bundle.getStringArrayList("path_list");
                String string6 = bundle.getString("observing_uri");
                long j10 = bundle.getLong("total", 0L);
                if (stringArrayList == null || j10 == 0) {
                    ch.c.c(LoggingConstants.VALUE_B, "[" + str + "] PUT_RECORD: pathList is null or totalCount is zero");
                } else {
                    ArrayList arrayList7 = new ArrayList();
                    Uri.parse(string6);
                    File fileE = b.e(bVar, context);
                    HashMap map2 = bVar.f11231b;
                    File file2 = new File(fileE, e.r("BACKUP_", str, "_RestoredID"));
                    try {
                        Iterator<String> it4 = stringArrayList.iterator();
                        while (it4.hasNext()) {
                            Iterator<String> it5 = it4;
                            str2 = str7;
                            try {
                                arrayList7.add(new JsonReader(new FileReader(new File(b.e(bVar, context), it4.next()))));
                                it4 = it5;
                                str7 = str2;
                            } catch (Exception e13) {
                                e = e13;
                                aVar3 = null;
                                int i18 = b.f11229e;
                                ch.c.b(LoggingConstants.VALUE_B, "[" + str + "] Exception", e);
                                it2 = arrayList7.iterator();
                                while (it2.hasNext()) {
                                    try {
                                        ((JsonReader) it2.next()).close();
                                        stackTraceString2 = str2;
                                    } catch (Exception e14) {
                                        stackTraceString2 = Log.getStackTraceString(e14);
                                    }
                                    int i19 = b.f11229e;
                                    ch.c.c(LoggingConstants.VALUE_B, "[" + str + "] PUT_RECORD: result: " + stackTraceString2);
                                }
                                if (aVar3 != null) {
                                    aVar3.b();
                                }
                                try {
                                    arrayList2 = (List) map2.get(str);
                                    if (arrayList2 == null) {
                                        arrayList2 = new ArrayList();
                                    }
                                    arrayList2.addAll(b.d(bVar, new JsonReader(new FileReader(file2))));
                                    map2.put(str, arrayList2);
                                    break;
                                } catch (FileNotFoundException e15) {
                                    e15.printStackTrace();
                                }
                                bundle11.putBoolean("is_success", false);
                                return bundle11;
                            } catch (Throwable th11) {
                                th = th11;
                                aVar3 = null;
                                aVar4 = aVar3;
                                th2 = th;
                                it = arrayList7.iterator();
                                while (it.hasNext()) {
                                    try {
                                        ((JsonReader) it.next()).close();
                                        stackTraceString = str2;
                                    } catch (Exception e16) {
                                        stackTraceString = Log.getStackTraceString(e16);
                                    }
                                    int i20 = b.f11229e;
                                    ch.c.c(LoggingConstants.VALUE_B, "[" + str + "] PUT_RECORD: result: " + stackTraceString);
                                }
                                if (aVar4 != null) {
                                    aVar4.b();
                                }
                                try {
                                    arrayList = (List) map2.get(str);
                                    if (arrayList == null) {
                                        arrayList = new ArrayList();
                                    }
                                    arrayList.addAll(b.d(bVar, new JsonReader(new FileReader(file2))));
                                    map2.put(str, arrayList);
                                    throw th2;
                                } catch (FileNotFoundException e17) {
                                    e17.printStackTrace();
                                    throw th2;
                                }
                            }
                        }
                        str2 = str7;
                        aVar3 = new eh.a(str, new JsonWriter(new FileWriter(file2)));
                        try {
                            try {
                                aVar3.a();
                                new c(arrayList7);
                                e.w(obj);
                                throw null;
                            } catch (Exception e18) {
                                e = e18;
                                int i110 = b.f11229e;
                                ch.c.b(LoggingConstants.VALUE_B, "[" + str + "] Exception", e);
                                it2 = arrayList7.iterator();
                                while (it2.hasNext()) {
                                    ((JsonReader) it2.next()).close();
                                    stackTraceString2 = str2;
                                    int i111 = b.f11229e;
                                    ch.c.c(LoggingConstants.VALUE_B, "[" + str + "] PUT_RECORD: result: " + stackTraceString2);
                                }
                                if (aVar3 != null) {
                                    aVar3.b();
                                }
                                arrayList2 = (List) map2.get(str);
                                if (arrayList2 == null) {
                                    arrayList2 = new ArrayList();
                                }
                                arrayList2.addAll(b.d(bVar, new JsonReader(new FileReader(file2))));
                                map2.put(str, arrayList2);
                                bundle11.putBoolean("is_success", false);
                                return bundle11;
                            }
                        } catch (Throwable th12) {
                            th = th12;
                            aVar4 = aVar3;
                            th2 = th;
                            it = arrayList7.iterator();
                            while (it.hasNext()) {
                                ((JsonReader) it.next()).close();
                                stackTraceString = str2;
                                int i21 = b.f11229e;
                                ch.c.c(LoggingConstants.VALUE_B, "[" + str + "] PUT_RECORD: result: " + stackTraceString);
                            }
                            if (aVar4 != null) {
                                aVar4.b();
                            }
                            arrayList = (List) map2.get(str);
                            if (arrayList == null) {
                                arrayList = new ArrayList();
                            }
                            arrayList.addAll(b.d(bVar, new JsonReader(new FileReader(file2))));
                            map2.put(str, arrayList);
                            throw th2;
                        }
                    } catch (Exception e19) {
                        e = e19;
                        str2 = str7;
                    } catch (Throwable th13) {
                        th = th13;
                        str2 = str7;
                    }
                }
                return bundle11;
            case 7:
                int i22 = b.f11229e;
                ch.c.c(LoggingConstants.VALUE_B, "[" + str + "] BACKUP_PREPARE");
                new Bundle();
                e.w(obj);
                dh.a.a(context).b(str, false);
                bVar.f11232c.put(str, new ArrayList());
                throw null;
            case 8:
                new Bundle();
                boolean z9 = bundle.getBoolean("is_success");
                dh.a.a(context).b(str, false);
                List<ParcelFileDescriptor> list = (List) bVar.f11232c.get(str);
                if (list != null) {
                    for (ParcelFileDescriptor parcelFileDescriptor4 : list) {
                        if (parcelFileDescriptor4 != null) {
                            try {
                                parcelFileDescriptor4.close();
                            } catch (IOException e20) {
                                e20.printStackTrace();
                            }
                        }
                    }
                }
                if (!z9) {
                    e.w(obj);
                    throw null;
                }
                dh.a aVarA = dh.a.a(context);
                long jCurrentTimeMillis = System.currentTimeMillis();
                aVarA.getClass();
                ch.c.c(LoggingConstants.VALUE_A, "[" + str + "] setLastBackupTime: " + jCurrentTimeMillis);
                aVarA.f8868a.edit().putLong(str + "_LAST_BACKUP_TIME", jCurrentTimeMillis).apply();
                e.w(obj);
                throw null;
            case 9:
                int i23 = b.f11229e;
                ch.c.c(LoggingConstants.VALUE_B, "[" + str + "] RESTORE_PREPARE");
                new Bundle();
                e.w(obj);
                dh.a.a(context).b(str, false);
                bVar.f11232c.put(str, new ArrayList());
                bVar.f11231b.put(str, new ArrayList());
                throw null;
            case 10:
                boolean z10 = bundle.getBoolean("is_success");
                new Bundle();
                List arrayList8 = (List) bVar.f11231b.get(str);
                if (arrayList8 == null) {
                    arrayList8 = new ArrayList();
                }
                List list2 = arrayList8;
                int i24 = b.f11229e;
                ch.c.c(LoggingConstants.VALUE_B, "[" + str + "] RESTORE_COMPLETE: isSuccess: " + z10 + ", processedKeyListSize: " + list2.size());
                dh.a.a(context).b(str, false);
                List<ParcelFileDescriptor> list3 = (List) bVar.f11232c.get(str);
                if (list3 != null) {
                    for (ParcelFileDescriptor parcelFileDescriptor5 : list3) {
                        if (parcelFileDescriptor5 != null) {
                            try {
                                parcelFileDescriptor5.close();
                            } catch (IOException e21) {
                                e21.printStackTrace();
                            }
                        }
                    }
                }
                if (!z10) {
                    e.w(obj);
                    throw null;
                }
                Iterator it6 = dh.b.Y(context).Z(str).iterator();
                while (it6.hasNext()) {
                    new File(b.e(bVar, context), (String) it6.next()).delete();
                }
                dh.b.Y(context).U(str);
                e.w(obj);
                throw null;
            case 11:
                ArrayList<String> stringArrayList2 = bundle.getStringArrayList("path_list");
                if (stringArrayList2 != null) {
                    int i25 = b.f11229e;
                    StringBuilder sbT = e.t("[", str, "] DELETE_RESTORE_FILE: ");
                    sbT.append(stringArrayList2.size());
                    ch.c.c(LoggingConstants.VALUE_B, sbT.toString());
                    Iterator<String> it7 = stringArrayList2.iterator();
                    while (it7.hasNext()) {
                        new File(context.getFilesDir(), it7.next()).delete();
                    }
                }
                Bundle bundle12 = new Bundle();
                bundle12.putBoolean("is_success", true);
                return bundle12;
            default:
                int i26 = b.f11229e;
                ch.c.c(LoggingConstants.VALUE_B, "[" + str + "] COMPLETE_FILE");
                Bundle bundle13 = new Bundle();
                bundle13.putBoolean("is_success", true);
                String string7 = bundle.getString("path");
                if (string7 == null) {
                    bundle13.putBoolean("is_success", false);
                } else {
                    File file3 = new File(context.getFilesDir(), string7);
                    gh.c cVar = new gh.c(string7, bundle.getString("checksum"), bundle.getString("startKey"), bundle.getString("nextKey"), bundle.getBoolean("complete"));
                    cVar.f12221b = file3.length();
                    file3.length();
                    if (dh.b.Y(context).N(str, cVar) == -1) {
                        bundle13.putBoolean("is_success", false);
                    }
                }
                return bundle13;
        }
    }
}
