package hc;

import android.content.Context;
import com.honeyspace.sdk.HoneyActionController;
import com.honeyspace.sdk.HoneySharedData;
import dagger.internal.Factory;

/* JADX INFO: loaded from: classes2.dex */
public abstract class n2 implements Factory {
    public static m2 a(Context context, HoneySharedData honeySharedData, HoneyActionController honeyActionController, cc.f fVar, cc.c cVar) {
        return new m2(context, honeySharedData, honeyActionController, fVar, cVar);
    }
}
