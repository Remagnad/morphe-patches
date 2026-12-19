package eb;

import android.content.Context;
import android.content.SharedPreferences;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class r1 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f9540e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f9541h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final um.c f9542i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f9543j = "OpenFolderColorPicker";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public r2.b f9544k;

    public r1(int i6, Context context, g1.l lVar) {
        this.f9540e = context;
        this.f9541h = i6;
        this.f9542i = lVar;
    }

    public final int[] a() {
        String string = this.f9540e.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).getString("FolderView.RECENTLY_USED_COLOR", null);
        if (string == null) {
            return null;
        }
        List listD0 = dn.n.D0(string, new String[]{","});
        ArrayList arrayList = new ArrayList();
        for (Object obj : listD0) {
            if (!gi.k.d((String) obj, "")) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            arrayList2.add(Integer.valueOf(Integer.parseInt((String) it.next())));
        }
        return nm.m.V0(arrayList2);
    }

    public final void b(int i6) {
        if (this.f9541h == i6) {
            return;
        }
        this.f9542i.invoke(Integer.valueOf(i6));
        Context context = this.f9540e;
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit();
        List<String> listS0 = null;
        String string = context.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).getString("FolderView.RECENTLY_USED_COLOR", null);
        if (string != null) {
            List listD0 = dn.n.D0(string, new String[]{","});
            ArrayList arrayList = new ArrayList();
            for (Object obj : listD0) {
                if (!gi.k.d((String) obj, "")) {
                    arrayList.add(obj);
                }
            }
            listS0 = nm.m.S0(arrayList, 6);
        }
        LogTagBuildersKt.info(this, "createNewRecentColor: " + listS0);
        String str = i6 + ",";
        if (listS0 != null) {
            for (String str2 : listS0) {
                if (!gi.k.d(String.valueOf(i6), str2)) {
                    str = ((Object) str) + str2 + ",";
                }
            }
        }
        editorEdit.putString("FolderView.RECENTLY_USED_COLOR", str);
        editorEdit.apply();
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f9543j;
    }
}
