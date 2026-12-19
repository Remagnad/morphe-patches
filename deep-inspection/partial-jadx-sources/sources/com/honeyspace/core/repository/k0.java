package com.honeyspace.core.repository;

import android.os.CancellationSignal;
import com.honeyspace.data.db.SpaceListDB;
import com.honeyspace.sdk.database.HoneySpaceDataSource;
import com.honeyspace.sdk.database.entity.SpaceData;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;

/* JADX INFO: loaded from: classes.dex */
public final class k0 implements HoneySpaceDataSource {

    @Inject
    public SpaceListDB spaceListDB;

    @Inject
    public k0() {
    }

    public final SpaceListDB a() {
        SpaceListDB spaceListDB = this.spaceListDB;
        if (spaceListDB != null) {
            return spaceListDB;
        }
        gi.k.Z("spaceListDB");
        throw null;
    }

    @Override // com.honeyspace.sdk.database.HoneySpaceDataSource
    public final Object delete(SpaceData spaceData, Continuation continuation) {
        w8.h0 h0VarR = a().r();
        Object objW = gi.k.w((f3.d0) h0VarR.f24860a, new w8.f0(h0VarR, spaceData, 1), continuation);
        return objW == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objW : mm.n.f17980a;
    }

    @Override // com.honeyspace.sdk.database.HoneySpaceDataSource
    public final Object get(String str, Continuation continuation) {
        w8.h0 h0VarR = a().r();
        h0VarR.getClass();
        f3.l0 l0VarY = f3.l0.Y(1, "SELECT * FROM space WHERE db_name = ?");
        if (str == null) {
            l0VarY.L(1);
        } else {
            l0VarY.i(1, str);
        }
        return gi.k.v((f3.d0) h0VarR.f24860a, new CancellationSignal(), new w8.g0(h0VarR, l0VarY, 1), continuation);
    }

    @Override // com.honeyspace.sdk.database.HoneySpaceDataSource
    public final Object getAll(Continuation continuation) {
        return a().r().q(continuation);
    }

    @Override // com.honeyspace.sdk.database.HoneySpaceDataSource
    public final Object insert(SpaceData spaceData, Continuation continuation) {
        w8.h0 h0VarR = a().r();
        Object objW = gi.k.w((f3.d0) h0VarR.f24860a, new w8.f0(h0VarR, spaceData, 0), continuation);
        return objW == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objW : mm.n.f17980a;
    }

    @Override // com.honeyspace.sdk.database.HoneySpaceDataSource
    public final Object update(SpaceData spaceData, Continuation continuation) {
        w8.h0 h0VarR = a().r();
        Object objW = gi.k.w((f3.d0) h0VarR.f24860a, new w8.f0(h0VarR, spaceData, 2), continuation);
        return objW == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objW : mm.n.f17980a;
    }
}
