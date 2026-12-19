package df;

import android.app.prediction.AppTarget;
import android.appwidget.AppWidgetProviderInfo;
import android.content.ComponentName;
import android.graphics.drawable.Drawable;
import android.os.Process;
import android.os.UserHandle;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.samsung.android.honeyboard.plugins.board.BoardRequestInfo;
import com.sec.android.app.launcher.R;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import nm.m;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ f f8841e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Map f8842h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(f fVar, Map map, Continuation continuation) {
        super(2, continuation);
        this.f8841e = fVar;
        this.f8842h = map;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new c(this.f8841e, this.f8842h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        ComponentName componentName = new ComponentName(BoardRequestInfo.VALUE_BOARD_SEARCH_PREVIEW_TYPE_SUGGESTION, "suggestion.");
        UserHandle userHandleMyUserHandle = Process.myUserHandle();
        k.l(userHandleMyUserHandle, "myUserHandle()");
        ComponentKey componentKey = new ComponentKey(componentName, userHandleMyUserHandle);
        f fVar = this.f8841e;
        String string = fVar.j().getResources().getString(R.string.suggestions);
        k.l(string, "context.resources.getString(R.string.suggestions)");
        Drawable drawableC = f.c(fVar);
        Map map = this.f8842h;
        List<AppTarget> listI = fVar.i(map);
        ArrayList arrayList = new ArrayList(cn.n.u0(listI, 10));
        for (AppTarget appTarget : listI) {
            ComponentName componentName2 = new ComponentName(appTarget.getPackageName(), com.honeyspace.ui.common.parser.a.j(appTarget.getPackageName(), "."));
            UserHandle user = appTarget.getUser();
            k.l(user, "it.user");
            List list = (List) map.get(new ComponentKey(componentName2, user));
            arrayList.add(list != null ? (AppWidgetProviderInfo) m.H0(list) : null);
        }
        return new WidgetListData(componentKey, string, drawableC, f.a(fVar, arrayList), new ArrayList(), 0);
    }
}
