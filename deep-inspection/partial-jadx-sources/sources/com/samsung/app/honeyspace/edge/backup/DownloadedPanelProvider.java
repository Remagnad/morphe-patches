package com.samsung.app.honeyspace.edge.backup;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.UriMatcher;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.net.Uri;
import android.util.Log;
import com.android.systemui.shared.system.PeopleProviderUtils;
import com.sec.android.app.launcher.R;
import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public class DownloadedPanelProvider extends ContentProvider {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final UriMatcher f7807e;

    static {
        Uri.parse("content://com.samsung.app.honeyspace.edge.backup.DownloadedPanelProvider/package_size");
        UriMatcher uriMatcher = new UriMatcher(-1);
        f7807e = uriMatcher;
        uriMatcher.addURI("com.samsung.app.honeyspace.edge.backup.DownloadedPanelProvider", "package_size", 1);
        uriMatcher.addURI("com.samsung.app.honeyspace.edge.backup.DownloadedPanelProvider", "support_downloaded_panel", 2);
    }

    public static long a(File file) {
        if (!file.isDirectory()) {
            return file.length();
        }
        File[] fileArrListFiles = file.listFiles();
        long jA = 0;
        if (fileArrListFiles == null) {
            return 0L;
        }
        for (File file2 : fileArrListFiles) {
            jA += a(file2);
        }
        return jA;
    }

    @Override // android.content.ContentProvider
    public final int delete(Uri uri, String str, String[] strArr) {
        return 0;
    }

    @Override // android.content.ContentProvider
    public final String getType(Uri uri) {
        return null;
    }

    @Override // android.content.ContentProvider
    public final Uri insert(Uri uri, ContentValues contentValues) {
        return null;
    }

    @Override // android.content.ContentProvider
    public final boolean onCreate() {
        return false;
    }

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        long jA;
        int iMatch = f7807e.match(uri);
        int i6 = 0;
        if (iMatch != 1) {
            if (iMatch != 2) {
                return null;
            }
            MatrixCursor matrixCursor = new MatrixCursor(new String[]{"support_downloaded_panel"});
            Object[] objArr = new Object[1];
            objArr[0] = Integer.valueOf((!xj.a.f25722h || xj.a.f25724j) ? 0 : 1);
            matrixCursor.addRow(objArr);
            return matrixCursor;
        }
        Log.i("Edge.DownloadedPanelProvider", "Start get package size");
        MatrixCursor matrixCursor2 = new MatrixCursor(new String[]{PeopleProviderUtils.EXTRAS_KEY_PACKAGE_NAME, "package_size"});
        wk.g gVarD = wk.a.d(getContext());
        if (gVarD != null) {
            ArrayList arrayList = new ArrayList(Arrays.asList(getContext().getResources().getStringArray(R.array.edge_panels_priority)));
            ArrayList<yj.b> arrayListC = gVarD.c(1);
            StringBuilder sb2 = new StringBuilder("Downloaded panel : ");
            for (yj.b bVar : arrayListC) {
                if (bVar.f26162t && arrayList.contains(bVar.a())) {
                    Log.e("Edge.DownloadedPanelProvider", bVar.f() + " label hide");
                } else {
                    try {
                        ApplicationInfo applicationInfo = getContext().getPackageManager().getApplicationInfo(bVar.f(), i6);
                        jA = a(new File(applicationInfo.publicSourceDir));
                        String[] strArr3 = applicationInfo.splitPublicSourceDirs;
                        if (strArr3 != null) {
                            int length = strArr3.length;
                            for (int i10 = i6; i10 < length; i10++) {
                                jA += a(new File(strArr3[i10]));
                            }
                        }
                    } catch (PackageManager.NameNotFoundException unused) {
                        Log.e("Edge.DownloadedPanelProvider", "getPackageSize PackageManager.NameNotFoundException");
                        jA = 0;
                    }
                    if (jA == 0) {
                        Log.e("Edge.DownloadedPanelProvider", bVar.f() + " panel is available but size is 0");
                    } else {
                        sb2.append(bVar.f());
                        sb2.append("; ");
                        matrixCursor2.addRow(new Object[]{bVar.f(), Long.valueOf(jA)});
                    }
                    i6 = 0;
                }
            }
            Log.i("Edge.DownloadedPanelProvider", sb2.toString());
        }
        return matrixCursor2;
    }

    @Override // android.content.ContentProvider
    public final int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        return 0;
    }
}
