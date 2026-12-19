package wk;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.text.TextUtils;
import android.util.Log;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public abstract class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final ArrayList f25116a = new ArrayList();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final HashMap f25117b = new HashMap();

    public static int a(String str) {
        Integer num = (Integer) f25117b.get(str);
        if (num != null) {
            return num.intValue();
        }
        return -1;
    }

    public static void b(Context context) {
        PackageInfo packageInfo;
        String strS = hi.a.S();
        ArrayList arrayList = f25116a;
        int i6 = 0;
        if (arrayList.isEmpty()) {
            if (TextUtils.isEmpty(strS)) {
                ArrayList arrayList2 = new ArrayList();
                ArrayList arrayList3 = new ArrayList();
                arrayList2.clear();
                arrayList2.addAll(Arrays.asList(context.getResources().getStringArray(R.array.default_edge_panels)));
                arrayList.clear();
                Iterator it = arrayList2.iterator();
                int i10 = 0;
                while (it.hasNext()) {
                    ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString((String) it.next());
                    if (componentNameUnflattenFromString != null) {
                        try {
                            packageInfo = context.getPackageManager().getPackageInfo(componentNameUnflattenFromString.getPackageName(), 0);
                        } catch (PackageManager.NameNotFoundException e3) {
                            Log.e("Edge.PackageUtils", e3.getMessage(), e3);
                            packageInfo = null;
                        }
                        if (packageInfo != null) {
                            arrayList3.add(componentNameUnflattenFromString);
                            i10++;
                        } else {
                            Log.e("Edge.DefaultPanelHelper", "loadDefaultEdgePanels " + componentNameUnflattenFromString.getPackageName() + " NameNotFoundException");
                        }
                        if (1 == i10) {
                            break;
                        }
                    }
                }
                Iterator it2 = arrayList3.iterator();
                while (it2.hasNext()) {
                    arrayList.add(((ComponentName) it2.next()).getClassName());
                }
            } else {
                String[] strArrSplit = strS.split(";");
                arrayList.clear();
                Collections.addAll(arrayList, strArrSplit);
            }
        }
        HashMap map = f25117b;
        if (map.isEmpty()) {
            map.clear();
            String[] stringArray = context.getResources().getStringArray(R.array.edge_panels_priority);
            int length = stringArray.length;
            int length2 = stringArray.length;
            while (i6 < length2) {
                map.put(stringArray[i6], Integer.valueOf(length));
                i6++;
                length--;
            }
        }
    }
}
