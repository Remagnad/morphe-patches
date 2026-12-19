package k8;

import android.content.ComponentName;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Process;
import android.os.UserHandle;
import android.text.TextUtils;
import com.google.gson.m;
import com.google.gson.p;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.database.DenyIconDataSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import gi.k;
import i4.e;
import java.io.File;
import java.util.ArrayList;
import java.util.List;
import javax.inject.Inject;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class b implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneySystemSource f16186e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final DenyIconDataSource f16187h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f16188i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f16189j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ArrayList f16190k;

    @Inject
    public b(String str, HoneySystemSource honeySystemSource, DenyIconDataSource denyIconDataSource) {
        k.m(str, "_path");
        k.m(honeySystemSource, "honeySystemSource");
        k.m(denyIconDataSource, "denyIconDataSource");
        this.f16186e = honeySystemSource;
        this.f16187h = denyIconDataSource;
        this.f16188i = "DenyListRestore";
        this.f16190k = new ArrayList();
        this.f16189j = str.concat("/");
    }

    public final void a(p pVar) {
        String strB = b(pVar, "AppName");
        String strB2 = b(pVar, "AppPkgName");
        String strB3 = b(pVar, "AppComponentName");
        String strB4 = b(pVar, "AppStoreName");
        StringBuilder sbM = e.m("addDenyListInfoToList, ", strB, ", ", strB2, ", ");
        sbM.append(strB3);
        sbM.append(", ");
        sbM.append(strB4);
        LogTagBuildersKt.info(this, sbM.toString());
        if (TextUtils.isEmpty(strB) || TextUtils.isEmpty(strB2) || TextUtils.isEmpty(strB3)) {
            LogTagBuildersKt.warn(this, "Abnormal parsed data exist. appName : ".concat(strB));
            return;
        }
        ComponentName componentName = new ComponentName(strB2, strB3);
        HoneySystemSource honeySystemSource = this.f16186e;
        List<ComponentKey> activityList = honeySystemSource.getPackageSource().getActivityList();
        UserHandle userHandleMyUserHandle = Process.myUserHandle();
        k.l(userHandleMyUserHandle, "myUserHandle()");
        if (activityList.contains(new ComponentKey(componentName, userHandleMyUserHandle))) {
            LogTagBuildersKt.info(this, "package is already exist. appName : ".concat(strB));
            return;
        }
        a aVar = new a(componentName, strB, strB4, honeySystemSource);
        String str = this.f16189j;
        k.m(str, "path");
        ComponentName componentName2 = aVar.f16180e;
        String strK = com.honeyspace.ui.common.parser.a.k(str, componentName2.getPackageName(), ".png");
        if (new File(strK).exists()) {
            Bitmap bitmapDecodeFile = BitmapFactory.decodeFile(strK);
            n nVar = null;
            if (bitmapDecodeFile != null) {
                if (bitmapDecodeFile.getHeight() == 0 || bitmapDecodeFile.getWidth() == 0) {
                    bitmapDecodeFile = null;
                } else if (bitmapDecodeFile.getHeight() > 500) {
                    LogTagBuildersKt.info(aVar, "Too big to use original bitmap, w-" + bitmapDecodeFile.getWidth() + ", h-" + bitmapDecodeFile.getHeight());
                    bitmapDecodeFile = Bitmap.createScaledBitmap(bitmapDecodeFile, 500, 500, true);
                }
                aVar.f16184k = bitmapDecodeFile;
                nVar = n.f17980a;
            }
            if (nVar == null) {
                LogTagBuildersKt.warn(aVar, "Decoded Bitmap is null");
            }
        } else {
            LogTagBuildersKt.warn(aVar, "Not exist this image file : " + strK);
        }
        if (aVar.f16184k == null) {
            LogTagBuildersKt.warn(aVar, "Deny list icon icon image couldn't created. " + componentName2.getPackageName());
            aVar.f16184k = aVar.f16182i.getIconSource().getDefaultIcon();
        }
        this.f16190k.add(aVar);
    }

    public final String b(p pVar, String str) {
        m mVar = (m) pVar.f5798e.get(str);
        if (mVar == null) {
            LogTagBuildersKt.warn(this, "Can't get element string. ".concat(str));
            return "";
        }
        String strS = mVar.s();
        k.l(strS, "jsonElement.asString");
        return strS;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f16188i;
    }
}
