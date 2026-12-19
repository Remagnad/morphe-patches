package i2;

import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.ResolveInfo;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.Parcelable;
import android.os.UserHandle;
import android.os.UserManager;
import com.android.systemui.shared.system.PeopleProviderUtils;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.ui.common.data.SharedDataConstants;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import n2.e;

/* JADX INFO: loaded from: classes.dex */
public abstract class c extends b {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f14005e;

    public c(Context context) {
        this.f14005e = context;
    }

    /* JADX WARN: Code duplicated, block: B:34:0x00fe  */
    /* JADX WARN: Code duplicated, block: B:38:0x0129 A[Catch: NoSuchMethodError -> 0x0152, TryCatch #0 {NoSuchMethodError -> 0x0152, blocks: (B:35:0x011f, B:36:0x0123, B:38:0x0129, B:40:0x0142), top: B:47:0x011f }] */
    /* JADX WARN: Code duplicated, block: B:40:0x0142 A[Catch: NoSuchMethodError -> 0x0152, TRY_LEAVE, TryCatch #0 {NoSuchMethodError -> 0x0152, blocks: (B:35:0x011f, B:36:0x0123, B:38:0x0129, B:40:0x0142), top: B:47:0x011f }] */
    @Override // i2.b
    public final List a(int i6) {
        Intent intent;
        Iterator<UserHandle> it;
        int iSemGetIdentifier;
        List listSemQueryIntentActivitiesAsUser;
        int size;
        int i10;
        boolean z2;
        Context context = this.f14005e;
        x1.b.c(this, "getDataListFromSCS");
        ArrayList arrayList = new ArrayList();
        Uri uriWithAppendedPath = Uri.withAppendedPath(Uri.parse(PeopleProviderUtils.PEOPLE_PROVIDER_SCHEME + c()), SALoggingUtils.SA_APPLICATION);
        Bundle bundle = new Bundle();
        bundle.putString("android:query-arg-sql-selection", "*");
        boolean z3 = true;
        bundle.putBoolean("query-arg-all-apps", true);
        bundle.putInt("android:query-arg-limit", 10000);
        try {
            Cursor cursorQuery = context.getContentResolver().query(uriWithAppendedPath, null, bundle, null);
            if (cursorQuery == null) {
                if (cursorQuery != null) {
                }
                if (arrayList.size() == 0) {
                    x1.b.c(this, "getDataListFromPackageManager");
                    arrayList = new ArrayList();
                    intent = new Intent("android.intent.action.MAIN", (Uri) null);
                    intent.addCategory("android.intent.category.LAUNCHER");
                    try {
                        it = ((UserManager) context.getSystemService("user")).getUserProfiles().iterator();
                        while (it.hasNext()) {
                            iSemGetIdentifier = it.next().semGetIdentifier();
                            listSemQueryIntentActivitiesAsUser = context.getPackageManager().semQueryIntentActivitiesAsUser(intent, 0, iSemGetIdentifier);
                            size = listSemQueryIntentActivitiesAsUser.size();
                            for (i10 = 0; i10 < size; i10++) {
                                arrayList.add(b(iSemGetIdentifier, (ResolveInfo) listSemQueryIntentActivitiesAsUser.get(i10), i6));
                            }
                        }
                    } catch (NoSuchMethodError unused) {
                        x1.b.d(this, "Failed to call semGetIdentifier and semQueryIntentActivitiesAsUser");
                        int iH = k.H();
                        List<ResolveInfo> listQueryIntentActivities = context.getPackageManager().queryIntentActivities(intent, 0);
                        int size2 = listQueryIntentActivities.size();
                        for (int i11 = 0; i11 < size2; i11++) {
                            arrayList.add(b(iH, listQueryIntentActivities.get(i11), i6));
                        }
                    }
                }
                x1.b.c(this, "getDataList=" + arrayList.size());
                return arrayList;
            }
            try {
                if (cursorQuery.moveToFirst()) {
                    while (true) {
                        int columnIndex = cursorQuery.getColumnIndex(SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
                        int columnIndex2 = cursorQuery.getColumnIndex(ExternalMethodEvent.COMPONENT_NAME);
                        int columnIndex3 = cursorQuery.getColumnIndex(ParserConstants.ATTR_PACKAGE_NAME);
                        int columnIndex4 = cursorQuery.getColumnIndex("user");
                        if (columnIndex == -1 || columnIndex2 == -1 || columnIndex3 == -1) {
                            z2 = true;
                            x1.b.b(this, String.format("Can't find columnIndex (%s : %d, %s : %d, %s : %d, %s : %d)", SharedDataConstants.STACKED_WIDGET_LABEL_KEY, Integer.valueOf(columnIndex), ExternalMethodEvent.COMPONENT_NAME, Integer.valueOf(columnIndex2), ParserConstants.ATTR_PACKAGE_NAME, Integer.valueOf(columnIndex3), "user", Integer.valueOf(columnIndex4)));
                        } else {
                            String string = cursorQuery.getString(columnIndex);
                            String string2 = cursorQuery.getString(columnIndex2);
                            String string3 = cursorQuery.getString(columnIndex3);
                            String string4 = cursorQuery.getString(columnIndex4);
                            Parcelable.Creator<n2.c> creator = n2.c.CREATOR;
                            e eVar = new e(e2.b.g(string3, Integer.parseInt(string4), string2), i6);
                            eVar.f18019e = string;
                            arrayList.add(eVar);
                            z2 = z3;
                        }
                        if (!cursorQuery.moveToNext()) {
                            break;
                        }
                        z3 = z2;
                    }
                }
            } catch (Throwable th2) {
                try {
                    cursorQuery.close();
                    throw th2;
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                    throw th2;
                }
            }
            cursorQuery.close();
        } catch (RuntimeException e3) {
            e3.printStackTrace();
        }
        if (arrayList.size() == 0) {
            x1.b.c(this, "getDataListFromPackageManager");
            arrayList = new ArrayList();
            intent = new Intent("android.intent.action.MAIN", (Uri) null);
            intent.addCategory("android.intent.category.LAUNCHER");
            it = ((UserManager) context.getSystemService("user")).getUserProfiles().iterator();
            while (it.hasNext()) {
                iSemGetIdentifier = it.next().semGetIdentifier();
                listSemQueryIntentActivitiesAsUser = context.getPackageManager().semQueryIntentActivitiesAsUser(intent, 0, iSemGetIdentifier);
                size = listSemQueryIntentActivitiesAsUser.size();
                while (i10 < size) {
                    arrayList.add(b(iSemGetIdentifier, (ResolveInfo) listSemQueryIntentActivitiesAsUser.get(i10), i6));
                }
            }
        }
        x1.b.c(this, "getDataList=" + arrayList.size());
        return arrayList;
    }

    public final e b(int i6, ResolveInfo resolveInfo, int i10) {
        ActivityInfo activityInfo = resolveInfo.activityInfo;
        String str = activityInfo.applicationInfo.packageName;
        String str2 = activityInfo.name;
        Parcelable.Creator<n2.c> creator = n2.c.CREATOR;
        e eVar = new e(e2.b.g(str, i6, str2), i10);
        eVar.f18019e = resolveInfo.loadLabel(this.f14005e.getPackageManager()).toString();
        return eVar;
    }

    public abstract String c();
}
