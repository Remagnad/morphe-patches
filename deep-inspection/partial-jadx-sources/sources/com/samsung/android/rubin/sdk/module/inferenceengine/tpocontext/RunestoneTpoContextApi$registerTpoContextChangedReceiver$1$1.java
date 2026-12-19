package com.samsung.android.rubin.sdk.module.inferenceengine.tpocontext;

import com.samsung.android.rubin.sdk.module.inferenceengine.tpocontext.model.TpoContextEvent;
import java.util.List;
import kotlin.jvm.internal.j;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public /* synthetic */ class RunestoneTpoContextApi$registerTpoContextChangedReceiver$1$1 extends j implements e {
    public RunestoneTpoContextApi$registerTpoContextChangedReceiver$1$1(Object obj) {
        super(2, obj, RunestoneTpoEventReceiver.class, "onReceived", "onReceived(Lcom/samsung/android/rubin/sdk/module/inferenceengine/tpocontext/model/TpoContextEvent;Ljava/util/List;)V");
    }

    @Override // um.e
    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
        invoke((TpoContextEvent) obj, (List<TpoContextEvent>) obj2);
        return n.f17980a;
    }

    public final void invoke(TpoContextEvent tpoContextEvent, List<TpoContextEvent> list) {
        ((RunestoneTpoEventReceiver) this.receiver).onReceived(tpoContextEvent, list);
    }
}
