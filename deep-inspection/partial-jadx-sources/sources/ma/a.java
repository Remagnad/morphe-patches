package ma;

import android.content.ContentValues;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.common.model.StatusLoggingHelper;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ j8.m0 f17563e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(j8.m0 m0Var, Continuation continuation) {
        super(2, continuation);
        this.f17563e = m0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new a(this.f17563e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        a aVar = (a) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        aVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        int i6;
        int i10;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        j8.m0 m0Var = this.f17563e;
        List list = (List) m0Var.f15037h;
        if (!list.isEmpty()) {
            LogTagBuildersKt.info(m0Var, m0Var + " updateStatusLog");
            ArrayList arrayList = new ArrayList();
            arrayList.addAll(list);
            if (arrayList.isEmpty()) {
                i6 = 0;
            } else {
                Iterator it = arrayList.iterator();
                i6 = 0;
                while (it.hasNext()) {
                    if ((((ha.e) it.next()).c() instanceof FolderItem) && (i6 = i6 + 1) < 0) {
                        uh.a.j0();
                        throw null;
                    }
                }
            }
            j8.m0.d(m0Var, SALogging.Constants.Status.APPS_FOLDER_COUNT, i6, null, 4);
            if (arrayList.isEmpty()) {
                i10 = 0;
            } else {
                Iterator it2 = arrayList.iterator();
                if (!it2.hasNext()) {
                    throw new NoSuchElementException();
                }
                int iD = ((ha.e) it2.next()).d();
                while (it2.hasNext()) {
                    int iD2 = ((ha.e) it2.next()).d();
                    if (iD < iD2) {
                        iD = iD2;
                    }
                }
                i10 = iD + 1;
            }
            j8.m0.d(m0Var, SALogging.Constants.Status.APPS_PAGE_COUNT, i10, null, 4);
            j8.m0.d(m0Var, SALogging.Constants.Status.APPS_APP_ICON_COUNT, arrayList.size(), null, 4);
            j8.m0.d(m0Var, SALogging.Constants.Status.APPS_SORT_STATUS, ((Number) ((um.a) m0Var.f15040k).mo181invoke()).intValue(), null, 4);
            ContentValues folderData = ((StatusLoggingHelper) m0Var.f15039j).getFolderData(false, (DisplayType) ((um.a) m0Var.f15041l).mo181invoke());
            if (folderData != null) {
                String asString = folderData.getAsString(StatusLoggingHelper.FOLDER_CHILDREN_COUNT);
                gi.k.l(asString, "getFolderContentValue(it, FOLDER_CHILDREN_COUNT)");
                j8.m0.d(m0Var, SALogging.Constants.Status.APPS_FOLDER_APP_COUNT, 0, asString, 2);
                String asString2 = folderData.getAsString(StatusLoggingHelper.FOLDER_COLOR);
                gi.k.l(asString2, "getFolderContentValue(it, FOLDER_COLOR)");
                j8.m0.d(m0Var, SALogging.Constants.Status.APPS_FOLDER_COLOR, 0, asString2, 2);
                String asString3 = folderData.getAsString(StatusLoggingHelper.FOLDER_COUNT);
                gi.k.l(asString3, "getFolderContentValue(it, FOLDER_COUNT)");
                j8.m0.d(m0Var, SALogging.Constants.Status.APPS_FOLDER_COUNT, 0, asString3, 2);
                String asString4 = folderData.getAsString(StatusLoggingHelper.FOLDER_CHILDREN_DETAIL);
                StringBuilder sbO = com.honeyspace.ui.common.parser.a.o("{\"none\":[");
                ArrayList arrayList2 = new ArrayList();
                for (Object obj2 : arrayList) {
                    if (obj2 instanceof ha.c) {
                        arrayList2.add(obj2);
                    }
                }
                Iterator it3 = arrayList2.iterator();
                while (it3.hasNext()) {
                    sbO.append("\"" + ((ha.c) it3.next()).f12930e.getComponent().getPackageName() + "\",");
                }
                if (!arrayList2.isEmpty()) {
                    sbO.setLength(sbO.length() - 1);
                }
                sbO.append("]}");
                String string = sbO.toString();
                gi.k.l(string, "toString()");
                j8.m0.d(m0Var, SALogging.Constants.Status.APPS_FOLDER_APP_LIST, 0, com.honeyspace.ui.common.parser.a.k(asString4, ",", string), 2);
                String asString5 = folderData.getAsString(StatusLoggingHelper.FOLDER_USE_TITLE);
                gi.k.l(asString5, "getFolderContentValue(it, FOLDER_USE_TITLE)");
                j8.m0.d(m0Var, SALogging.Constants.Status.APPS_FOLDER_CUSTOM_NAME, 0, asString5, 2);
            }
        }
        return mm.n.f17980a;
    }
}
