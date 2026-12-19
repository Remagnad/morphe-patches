package com.honeyspace.core.repository;

import android.appwidget.AppWidgetHost;
import android.content.Context;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.data.db.SpaceDB;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.SpaceData;
import com.honeyspace.sdk.database.field.ItemType;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int[] f5935e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ArrayList f5936h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f5937i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ AppWidgetHost f5938j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ j f5939k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(AppWidgetHost appWidgetHost, j jVar, Continuation continuation) {
        super(2, continuation);
        this.f5938j = appWidgetHost;
        this.f5939k = jVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new g(this.f5938j, this.f5939k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        int[] appWidgetIds;
        ArrayList arrayList;
        Object objQ;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f5937i;
        AppWidgetHost appWidgetHost = this.f5938j;
        j jVar = this.f5939k;
        try {
            if (i6 == 0) {
                uh.a.l0(obj);
                appWidgetIds = appWidgetHost.getAppWidgetIds();
                String string = Arrays.toString(appWidgetIds);
                gi.k.l(string, "toString(this)");
                LogTagBuildersKt.info(jVar, "sanitizeAppWidget all widget ids : ".concat(string));
                arrayList = new ArrayList();
                w8.h0 h0VarR = jVar.f5981n.r();
                this.f5935e = appWidgetIds;
                this.f5936h = arrayList;
                this.f5937i = 1;
                objQ = h0VarR.q(this);
                if (objQ == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                arrayList = this.f5936h;
                int[] iArr = this.f5935e;
                uh.a.l0(obj);
                appWidgetIds = iArr;
                objQ = obj;
            }
            for (SpaceData spaceData : (Iterable) objQ) {
                if (gi.k.d(spaceData.getDbName(), jVar.f5980m.getName())) {
                    Iterator<T> it = jVar.f5978k.getHoneyData(ItemType.WIDGET).iterator();
                    while (it.hasNext()) {
                        arrayList.add(Boxing.boxInt(((ItemData) it.next()).getAppWidgetId()));
                    }
                } else {
                    SpaceDB spaceDBC = j.c(jVar, spaceData.getDbName());
                    Iterator it2 = spaceDBC.s().a(ItemType.WIDGET.getValue()).iterator();
                    while (it2.hasNext()) {
                        arrayList.add(Boxing.boxInt(((ItemData) it2.next()).getAppWidgetId()));
                    }
                    spaceDBC.d();
                }
            }
            j.h(jVar, arrayList);
            String string2 = Arrays.toString(nm.m.V0(arrayList));
            gi.k.l(string2, "toString(this)");
            LogTagBuildersKt.info(jVar, "sanitizeAppWidget valid widget ids : " + string2);
            gi.k.l(appWidgetIds, "allWidgetIds");
            for (int i10 : appWidgetIds) {
                if (!arrayList.contains(Boxing.boxInt(i10))) {
                    Context context = jVar.f5974e;
                    CoroutineScope coroutineScope = jVar.f5975h;
                    String string3 = Arrays.toString(appWidgetIds);
                    gi.k.l(string3, "toString(this)");
                    String string4 = Arrays.toString(nm.m.V0(arrayList));
                    gi.k.l(string4, "toString(this)");
                    LogTagBuildersKt.infoToFile$default(jVar, context, coroutineScope, "delete unused widget - " + i10 + " host widgets - " + string3 + " DB widgets - " + string4, null, 8, null);
                    appWidgetHost.deleteAppWidgetId(i10);
                }
            }
        } catch (Exception e3) {
            LogTagBuildersKt.warn(jVar, "Error occurred during sanitize app widget : " + e3);
        }
        return mm.n.f17980a;
    }
}
