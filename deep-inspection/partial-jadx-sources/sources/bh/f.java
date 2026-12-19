package bh;

import android.os.Bundle;
import android.os.ParcelFileDescriptor;
import java.io.File;
import java.io.FileNotFoundException;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public abstract class f extends hh.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HashMap f3814a = new HashMap();

    public static Bundle d(Bundle bundle, String str) {
        ParcelFileDescriptor parcelFileDescriptorOpen;
        ch.c.c("f", "[" + str + "] getFileDescriptor");
        Bundle bundle2 = new Bundle();
        String string = bundle.getString("path");
        if (string != null) {
            ch.c.c("f", "[" + str + "] RESTORE_FILE: path: " + string);
            ch.c.c("FileTool", "openFile !!  path : ".concat(string));
            String[] strArrSplit = string.split("/");
            ch.c.c("FileTool", "filename !!  uri : " + strArrSplit[strArrSplit.length + (-1)]);
            File file = new File(string);
            if (file.getParentFile() != null) {
                file.getParentFile().mkdirs();
            }
            try {
                parcelFileDescriptorOpen = ParcelFileDescriptor.open(file, 939524096);
            } catch (FileNotFoundException e3) {
                ch.c.b("FileTool", "Unable to open file ".concat(string), e3);
                parcelFileDescriptorOpen = null;
            }
            bundle2.putParcelable("file_descriptor", parcelFileDescriptorOpen);
            bundle2.putBoolean("is_success", true);
        }
        return bundle2;
    }

    @Override // hh.a
    public final hh.b b(String str) {
        StringBuilder sb2 = new StringBuilder("getServiceHandler ");
        HashMap map = this.f3814a;
        sb2.append(map);
        ch.c.c("f", sb2.toString());
        return (hh.b) map.get(str);
    }
}
