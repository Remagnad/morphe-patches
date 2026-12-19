package com.honeyspace.core.repository;

import android.database.Cursor;
import android.database.sqlite.SQLiteBlobTooBigException;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.data.db.IconDB;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class m extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ o f6014e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(o oVar, Continuation continuation) {
        super(2, continuation);
        this.f6014e = oVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new m(this.f6014e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        m mVar = (m) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        mVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object objN;
        Object objN2;
        o oVar = this.f6014e;
        mm.n nVar = mm.n.f17980a;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        try {
            oVar.f6038l = nm.m.X0(oVar.f6033e.r().c());
            objN = nVar;
        } catch (Throwable th2) {
            objN = uh.a.n(th2);
        }
        Throwable thA = mm.h.a(objN);
        if (thA != null) {
            LogTagBuildersKt.errorInfo(oVar, "occurred exception during load deny icon " + thA);
            oVar.f6038l = new ArrayList();
            if (thA instanceof SQLiteBlobTooBigException) {
                LogTagBuildersKt.infoToFile$default(oVar, oVar.f6036j, oVar.f6034h, "remove item with 1M icon", null, 8, null);
                IconDB iconDB = oVar.f6033e;
                w8.h hVarR = iconDB.r();
                hVarR.getClass();
                f3.l0 l0VarY = f3.l0.Y(0, "SELECT component_name AS A FROM denylist WHERE length(icon) > (1024*1024)");
                ((f3.d0) hVarR.f24854h).b();
                Cursor cursorT = zn.a.T((f3.d0) hVarR.f24854h, l0VarY);
                try {
                    ArrayList arrayList = new ArrayList(cursorT.getCount());
                    while (cursorT.moveToNext()) {
                        arrayList.add(cursorT.isNull(0) ? null : cursorT.getString(0));
                    }
                    cursorT.close();
                    l0VarY.Z();
                    Iterator it = arrayList.iterator();
                    while (it.hasNext()) {
                        LogTagBuildersKt.infoToFile$default(oVar, oVar.f6036j, oVar.f6034h, android.support.v4.media.e.q("delete big icon item : ", (String) it.next()), null, 8, null);
                    }
                    w8.h hVarR2 = iconDB.r();
                    ((f3.d0) hVarR2.f24854h).b();
                    k3.j jVarC = ((k.d) hVarR2.f24858l).c();
                    ((f3.d0) hVarR2.f24854h).c();
                    try {
                        jVarC.l();
                        ((f3.d0) hVarR2.f24854h).p();
                        ((f3.d0) hVarR2.f24854h).l();
                        ((k.d) hVarR2.f24858l).h(jVarC);
                        try {
                            LogTagBuildersKt.info(oVar, "reload deny icon");
                            oVar.f6038l = nm.m.X0(iconDB.r().c());
                            objN2 = nVar;
                        } catch (Throwable th3) {
                            objN2 = uh.a.n(th3);
                        }
                        Throwable thA2 = mm.h.a(objN2);
                        if (thA2 != null) {
                            LogTagBuildersKt.infoToFile$default(oVar, oVar.f6036j, oVar.f6034h, "occurred exception again " + thA2, null, 8, null);
                            oVar.f6038l = new ArrayList();
                            iconDB.r().b();
                        }
                    } catch (Throwable th4) {
                        ((f3.d0) hVarR2.f24854h).l();
                        ((k.d) hVarR2.f24858l).h(jVarC);
                        throw th4;
                    }
                } catch (Throwable th5) {
                    cursorT.close();
                    l0VarY.Z();
                    throw th5;
                }
            } else {
                LogTagBuildersKt.infoToFile$default(oVar, oVar.f6036j, oVar.f6034h, "need handle this exception ".concat(k9.c.S0(thA)), null, 8, null);
            }
        }
        return nVar;
    }
}
