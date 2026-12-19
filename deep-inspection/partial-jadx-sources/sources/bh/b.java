package bh;

import android.content.Context;
import android.os.Bundle;
import android.os.ParcelFileDescriptor;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.ObjectInputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import org.json.JSONException;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements hh.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f3810a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ c f3811b;

    public /* synthetic */ b(c cVar, int i6) {
        this.f3810a = i6;
        this.f3811b = cVar;
    }

    @Override // hh.b
    public final Bundle a(Context context, Object obj, String str, Bundle bundle) {
        ArrayList arrayList;
        int i6 = this.f3810a;
        c cVar = this.f3811b;
        switch (i6) {
            case 0:
                int i10 = c.f3812c;
                ch.c.c("c", "[" + str + "] BACKUP_PREPARE");
                throw null;
            case 1:
                new HashMap();
                throw null;
            case 2:
                int i11 = c.f3812c;
                ch.c.c("c", "[" + str + "] BACKUP");
                ParcelFileDescriptor parcelFileDescriptor = (ParcelFileDescriptor) bundle.getParcelable("meta_pfd");
                cVar.getClass();
                try {
                    FileInputStream fileInputStream = new FileInputStream(((ParcelFileDescriptor) bundle.getParcelable("upload_key_list_pfd")).getFileDescriptor());
                    try {
                        ObjectInputStream objectInputStream = new ObjectInputStream(fileInputStream);
                        try {
                            arrayList = (ArrayList) objectInputStream.readObject();
                            ch.c.c("f", "[" + str + "] getUploadKeyList file : " + arrayList.size());
                            objectInputStream.close();
                            fileInputStream.close();
                            Bundle bundle2 = new Bundle();
                            if (parcelFileDescriptor == null) {
                                int i12 = c.f3812c;
                                ch.c.c("c", "[" + str + "] BACKUP: meta_pfd is null");
                                return bundle2;
                            }
                            e eVar = new e(parcelFileDescriptor);
                            try {
                                int i13 = c.f3812c;
                                ch.c.c("c", "BACKUP " + arrayList.size());
                                eVar.k();
                                throw null;
                            } catch (Throwable th2) {
                                try {
                                    eVar.d();
                                    eVar.b();
                                    break;
                                } catch (Exception e3) {
                                    e3.printStackTrace();
                                }
                                throw th2;
                            }
                        } catch (Throwable th3) {
                            try {
                                throw th3;
                            } catch (Throwable th4) {
                                try {
                                    objectInputStream.close();
                                    break;
                                } catch (Throwable th5) {
                                    th3.addSuppressed(th5);
                                }
                                throw th4;
                            }
                        }
                    } catch (Throwable th6) {
                        try {
                            throw th6;
                        } catch (Throwable th7) {
                            try {
                                fileInputStream.close();
                                break;
                            } catch (Throwable th8) {
                                th6.addSuppressed(th8);
                            }
                            throw th7;
                        }
                    }
                } catch (IOException | ClassNotFoundException unused) {
                    ch.c.b("f", "[" + str + "] can't read uploadKeyList", null);
                    arrayList = new ArrayList();
                }
                break;
            case 3:
                int i14 = c.f3812c;
                ch.c.c("c", "[" + str + "] BACKUP_COMPLETE");
                throw null;
            case 4:
                int i15 = c.f3812c;
                ch.c.c("c", "[" + str + "] RESTORE_PREPARE");
                throw null;
            case 5:
                int i16 = c.f3812c;
                ch.c.c("c", "[" + str + "] RESTORE");
                Bundle bundle3 = new Bundle();
                ParcelFileDescriptor parcelFileDescriptor2 = (ParcelFileDescriptor) bundle.getParcelable("meta_pfd");
                d dVar = new d(parcelFileDescriptor2);
                dVar.k();
                try {
                    cVar.f3813b = dVar.l();
                    throw null;
                } catch (IOException | JSONException e10) {
                    int i17 = c.f3812c;
                    ch.c.c("c", "[" + str + "] RESTORE " + e10);
                    bundle3.putBoolean("is_success", false);
                    return bundle3;
                }
            case 6:
                List list = cVar.f3813b;
                throw null;
            default:
                int i18 = c.f3812c;
                ch.c.c("c", "[" + str + "] RESTORE_COMPLETE");
                throw null;
        }
    }
}
