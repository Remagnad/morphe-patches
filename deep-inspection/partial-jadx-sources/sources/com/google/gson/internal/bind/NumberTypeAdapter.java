package com.google.gson.internal.bind;

import androidx.appcompat.widget.b3;
import com.google.gson.a0;
import com.google.gson.b0;
import com.google.gson.j;
import com.google.gson.n;
import com.google.gson.reflect.TypeToken;
import com.google.gson.v;
import com.google.gson.y;
import com.google.gson.z;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class NumberTypeAdapter extends a0 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final b0 f5632b = d(y.f5803h);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final z f5633a;

    public NumberTypeAdapter(v vVar) {
        this.f5633a = vVar;
    }

    public static b0 d(v vVar) {
        return new b0() { // from class: com.google.gson.internal.bind.NumberTypeAdapter.1
            @Override // com.google.gson.b0
            public final a0 a(j jVar, TypeToken typeToken) {
                if (typeToken.getRawType() == Number.class) {
                    return NumberTypeAdapter.this;
                }
                return null;
            }
        };
    }

    @Override // com.google.gson.a0
    public final Object b(c8.a aVar) throws IOException {
        int iR0 = aVar.r0();
        int iG = b3.g(iR0);
        if (iG == 5 || iG == 6) {
            return this.f5633a.a(aVar);
        }
        if (iG == 8) {
            aVar.n0();
            return null;
        }
        throw new n("Expecting number, got: " + android.support.v4.media.e.F(iR0) + "; at path " + aVar.d0(false));
    }

    @Override // com.google.gson.a0
    public final void c(c8.b bVar, Object obj) throws IOException {
        bVar.k0((Number) obj);
    }
}
